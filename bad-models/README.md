
## Bad NL Model

In `bad-math.rs` we have a simple proof that involves non-linear arithmetic.
This example was inspired by [a problem reported by a Dafny
user](https://github.com/dafny-lang/dafny/issues/4246) on a similar proof.


### Z3
We always run Z3 with non-linear reasoning turned off, since it has
historically been a significant source of instability.  In this example, Z3
cannot solve the query (saved as `z3/bad-math-query.smt2`), and produces a
model (saved as `z3/bad-math-model.smt2`) that makes the following assignments:
```
    p = 7062
    a = 558
    b = 1
    quotient = 1142
```
which are entirely inconsistent with the relationships in the original code and query.

### cvc5

We have not yet found a way to disable only NLA, so the example verifies,
so no model is produced.


## Bad Sequence Model

In `bad-seq.rs`, we have a simple program that takes in a sorted vector
of small (less than 10) values.  It pushes three values onto the end of 
the vector and then claims (erroneously) that the vector is sorted.

### Z3

Z3 correctly returns an error when given the query in `z3/bad-seq-query.smt2`.
If we look at the model (in `z3/bad-seq-model.smt2`), however, some of the
values are invalid (if I'm reading the model correctly).  In particular, Z3
reports that the original vector had length 7 (which is valid), but it assigns
the values in the final sequence to be:
`[11254, 11254, 11254, 11254, 11254, 11254, 11254, 11254, 11254, 123, 11254]`
The last two values are valid, but the value at index 8 should be 11,
and the values before index 8 should all be less than 10.

### cvc5
cvc5 correctly returns an error when given the query in `cvc5/bad-seq-query.smt2`.  
If we look at the model (in `cvc5/bad-seq-model.smt2`), however, some of the 
values are invalid (if I'm reading the model correctly).  In particular, cvc5 
reports that the original vector had length 19 (which is valid), but it assigns 
the values in the final sequence to be:
`[20, 20, ..., 20 11254, 123]`
The last two values are valid, but the value at index 19 should be 11 (not 20),
and the values before index 19 should all be less than 10 (not 20).

