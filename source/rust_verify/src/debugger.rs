use crate::spans::from_raw_span;
use air::ast::Ident;
use air::model::Model as AModel;
use rustc_span::Span;
use rustc_span::source_map::SourceMap;
use sise::Node;
use std::collections::HashMap;
use std::collections::HashSet;
use std::fmt;
use std::sync::Arc;
use vir::ast::VarIdent;
use vir::def::{SnapPos, SpanKind, suffix_local_unique_id, user_local_name};
use vir::messages::{Message, Span as ASpan};

#[derive(Debug)]
/// Rust-level model of a concrete counterexample
pub struct Debugger {
    /// Handle to the AIR-level model; only for internal use, e.g., for `eval`
    air_model: AModel,
    /// Internal mapping from a line in the source file to a snapshot ID
    line_map: HashMap<usize, Ident>,
    /// Mapping from a line in the source file to the set of visible variables
    line_vars: HashMap<usize, Vec<VarIdent>>,
    // the current line number
    line: usize,
}

impl Debugger {
    pub fn new(
        air_model: AModel,
        // _assign_map: &HashMap<*const ASpan, HashSet<Arc<String>>>,
        assign_map: &Vec<(ASpan, Vec<VarIdent>)>,
        snap_map: &Vec<(ASpan, SnapPos)>,
        source_map: &SourceMap,
    ) -> Debugger {
        let mut line_map = HashMap::new();
        let mut line_vars: HashMap<usize, Vec<VarIdent>> = HashMap::new();
        // let mut line_to_assigned = HashMap<usize, HashSet<Arc<String>>>::new();

        // for (air_span, vars) in assign_map {
        //     let span: &Span = &from_raw_span(&(*(*air_span)).raw_span);
        //     let (span_start, span_end) =
        //         source_map.is_valid_span(*span).expect("internal error: invalid Span");

        //     println!("{:?} {:?}", span_end.line, vars);
        // }
        for (air_span, vars) in assign_map {
            let span: &Span = &from_raw_span(&air_span.raw_span).expect("local span");
            let (span_start, span_end) =
                source_map.is_valid_span(*span).expect("internal error: invalid Span");
            for line in span_start.line..=span_end.line {
                line_vars.insert(line, vars.clone());
            }
        }

        if snap_map.len() > 0 {
            let (air_span, snap_pos) = &snap_map[0];
            let span: &Span = &from_raw_span(&air_span.raw_span).expect("local span");
            let (start, end) =
                source_map.is_valid_span(*span).expect("internal error: invalid Span");

            let mut min_snap: Ident = snap_pos.snapshot_id.clone();

            let mut min_line = start.line;
            let mut max_line = end.line;

            for (air_span, snap_pos) in snap_map {
                let span: &Span = &from_raw_span(&air_span.raw_span).expect("local span");
                let (span_start, span_end) =
                    source_map.is_valid_span(*span).expect("internal error: invalid Span");

                let cur_snap = snap_pos.snapshot_id.clone();
                let (start, end) = match snap_pos.kind {
                    SpanKind::Start => (span_start.line, span_start.line + 1),
                    SpanKind::Full => (span_start.line, span_end.line + 1),
                    SpanKind::End => (span_end.line, span_end.line + 1),
                };

                // println!("Apply {} to lines {}..{}", cur_snap, start, end);
                for line in start..end {
                    if line_map.contains_key(&line) && *(line_map.get(&line).unwrap()) != cur_snap {
                        println!("{:?} {:?}", *(line_map.get(&line).unwrap()), cur_snap);
                        panic!("unexpectedly mapping the same line to a different snapshot");
                    }
                    line_map.insert(line, cur_snap.clone());
                }

                if span_start.line < min_line {
                    min_line = span_start.line;
                    min_snap = cur_snap.clone();
                }
                max_line = std::cmp::max(max_line, span_end.line);
            }

            // Fill in any gaps
            let mut cur_snap = min_snap;
            for line in min_line..max_line {
                match line_map.get(&line) {
                    Some(snap) => {
                        // println!("{} assigned to {:?}", line, snap);
                        cur_snap = snap.clone();
                    }
                    None => {
                        // println!("{} (missing) assigned to {:?}", line, cur_snap);
                        let _ = line_map.insert(line, cur_snap.clone());
                    }
                }
            }
        }

        // Debugging sanity checks
        for (air_span, snap_pos) in snap_map {
            let span: &Span = &from_raw_span(&air_span.raw_span).expect("local span");
            let (start, end) =
                source_map.is_valid_span(*span).expect("internal error: invalid Span");
            // println!("Span from {} to {} => {:?}", start.line, end.line, snap_pos);
        }
        Debugger { air_model, line_map, line_vars, line: 0 }
    }

    fn set_line(&mut self, line: usize) {
        // if self.line_map.contains_key(&line) {
        if let None = self.line_map.get(&line) {
            println!("invalid line number {}, no snapshot found", line);
        } else {
            self.line = line;
            // println!("line number set to {}", line);
        }
    }

    fn translate_variable(&self, name: &str) -> Option<String> {
        let sid = self.line_map.get(&self.line)?;
        // let name = suffix_local_stmt_id(&(Arc::new(name.to_string())));
        // self.air_model.translate_variable(sid, &name)
        let vars = self.line_vars.get(&self.line)?;
        let mut selected: Option<VarIdent> = None;
        for var in vars {
            if user_local_name(var) == name {
                selected = Some(var.clone());
            }
        }
        let var = selected?;
        let air_ident = suffix_local_unique_id(&var);
        self.air_model.translate_variable(sid, &air_ident)
    }

    fn rewrite_eval_expr(&self, expr: &sise::Node) -> Option<sise::Node> {
        match expr {
            Node::Atom(var) => {
                let name = self.translate_variable(var)?;
                Some(Node::Atom(name))
            }
            Node::List(app) => {
                if let Node::Atom(var) = &app[0] {
                    // TODO: should use suffix_global_id + path_to_air_ident?
                    let mut func_name = var.clone();
                    func_name.push('.');
                    func_name.push('?');
                    let mut items = vec![Node::Atom(func_name)];
                    for name in app.iter().skip(1) {
                        let name = self.rewrite_eval_expr(name)?;
                        items.push(name);
                    }
                    Some(Node::List(items))
                } else {
                    None
                }
            }
        }
    }

    // fn eval_expr(&self, context: &mut air::context::Context, expr: &[u8]) {
    //     let mut parser = sise::Parser::new(expr);
    //     let node = sise::read_into_tree(&mut parser).unwrap();
    //     let expr = self.rewrite_eval_expr(&node).unwrap();
    //     let result = context.eval_expr(expr);
    //     println!("{}", result);

    fn eval_expr(&self, context: &mut air::context::Context, expr: &str) -> Result<String, String> {
        let mut parser = sise::Parser::new(expr.as_bytes());
        let node = sise::read_into_tree(&mut parser)
            .map_err(|e| format!("parse error: {e}"))?;
        let rewritten = self
            .rewrite_eval_expr(&node)
            .ok_or_else(|| "variable not found in current snapshot".to_string())?;
        Ok(context.eval_expr(rewritten))
    }

    pub fn start_shell(&mut self, context: &mut air::context::Context, error: &Message, source_map: &SourceMap) {
        println!("welcome to verus debugger shell");

        // Try to get line number from the error's primary span
        let error_line = error.spans.first()
            .and_then(|span| from_raw_span(&span.raw_span))
            .and_then(|rust_span| source_map.is_valid_span(rust_span).ok())
            .and_then(|(start_loc, _)| {
                let mut lines: Vec<_> = self.line_map.keys().cloned().collect();
                lines.sort();
                lines.iter()
                    .min_by_key(|&&line| (line as i64 - start_loc.line as i64).abs())
                    .copied()
            });
        
        if let Some(line) = error_line {
            self.set_line(line);
        } else if let Some(&first_line) = self.line_map.keys().min() {
            println!("could not determine error line, using first available line");
            self.set_line(first_line);
        } else {
            println!("no line mappings available");
            return;
        }
        
        if let Some(vars) = self.line_vars.get(&self.line).cloned() {
            println!("model:");
            for var in vars {
                let name = user_local_name(&var);
                match self.eval_expr(context, &name) {
                    Ok(value) => println!("    {} = {}", name, value),
                    Err(err) => println!("    {} = <{}>", name, err),
                }
            }
        } else {
            println!("no variables available at this line");
        }
    }
}

impl fmt::Display for Debugger {
    /// Dump the contents of the Rust model for debugging purposes
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "\nDisplaying model with {} lines\n", self.line_map.len())?;
        let mut lines: Vec<_> = self.line_map.iter().collect();
        lines.sort_by_key(|t| t.0);
        for (line, snap_id) in lines {
            write!(f, "Line {}: {}\n", line, snap_id)?;
        }
        Ok(())
    }
}
