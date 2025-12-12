(:version "4.12.5")
unknown
(:reason-unknown "(incomplete (theory arithmetic))")
(
  ;; universe for FuelId:
  ;;   FuelId!val!14 FuelId!val!8 FuelId!val!10 FuelId!val!3 FuelId!val!15 FuelId!val!0 FuelId!val!9 FuelId!val!2 FuelId!val!5 FuelId!val!6 FuelId!val!4 FuelId!val!1 FuelId!val!7 FuelId!val!11 FuelId!val!13 FuelId!val!12 
  ;; -----------
  ;; definitions for universe elements:
  (declare-fun FuelId!val!14 () FuelId)
  (declare-fun FuelId!val!8 () FuelId)
  (declare-fun FuelId!val!10 () FuelId)
  (declare-fun FuelId!val!3 () FuelId)
  (declare-fun FuelId!val!15 () FuelId)
  (declare-fun FuelId!val!0 () FuelId)
  (declare-fun FuelId!val!9 () FuelId)
  (declare-fun FuelId!val!2 () FuelId)
  (declare-fun FuelId!val!5 () FuelId)
  (declare-fun FuelId!val!6 () FuelId)
  (declare-fun FuelId!val!4 () FuelId)
  (declare-fun FuelId!val!1 () FuelId)
  (declare-fun FuelId!val!7 () FuelId)
  (declare-fun FuelId!val!11 () FuelId)
  (declare-fun FuelId!val!13 () FuelId)
  (declare-fun FuelId!val!12 () FuelId)
  ;; cardinality constraint:
  (forall ((x FuelId))
          (or (= x FuelId!val!14)
              (= x FuelId!val!8)
              (= x FuelId!val!10)
              (= x FuelId!val!3)
              (= x FuelId!val!15)
              (= x FuelId!val!0)
              (= x FuelId!val!9)
              (= x FuelId!val!2)
              (= x FuelId!val!5)
              (= x FuelId!val!6)
              (= x FuelId!val!4)
              (= x FuelId!val!1)
              (= x FuelId!val!7)
              (= x FuelId!val!11)
              (= x FuelId!val!13)
              (= x FuelId!val!12)))
  ;; -----------
  (define-fun fuel%vstd!multiset.group_multiset_axioms. () FuelId
    FuelId!val!2)
  (define-fun fuel%vstd!ptr.group_ptr_axioms. () FuelId
    FuelId!val!3)
  (define-fun fuel%vstd!std_specs.control_flow.group_control_flow_axioms. () FuelId
    FuelId!val!12)
  (define-fun fuel%vstd!std_specs.range.group_range_axioms. () FuelId
    FuelId!val!13)
  (define-fun fuel%vstd!std_specs.vec.group_vec_axioms. () FuelId
    FuelId!val!14)
  (define-fun fuel%vstd!set_lib.group_set_lib_axioms. () FuelId
    FuelId!val!8)
  (define-fun fuel%vstd!array.group_array_axioms. () FuelId
    FuelId!val!0)
  (define-fun tmp%1 () Bool
    false)
  (define-fun a! () Int
    558)
  (define-fun fuel%vstd!slice.group_slice_axioms. () FuelId
    FuelId!val!9)
  (define-fun b! () Int
    1)
  (define-fun fuel%vstd!string.group_string_axioms. () FuelId
    FuelId!val!10)
  (define-fun fuel%vstd!seq_lib.group_seq_lib_default. () FuelId
    FuelId!val!6)
  (define-fun SZ () Int
    32)
  (define-fun fuel_defaults () Bool
    true)
  (define-fun fuel%vstd!map.group_map_axioms. () FuelId
    FuelId!val!1)
  (define-fun quotient@ () Int
    1142)
  (define-fun fuel%vstd!set.group_set_axioms. () FuelId
    FuelId!val!7)
  (define-fun %%location_label%%0 () Bool
    true)
  (define-fun fuel%vstd!std_specs.bits.group_bits_axioms. () FuelId
    FuelId!val!11)
  (define-fun fuel%vstd!group_vstd_default. () FuelId
    FuelId!val!15)
  (define-fun fuel%vstd!seq.group_seq_axioms. () FuelId
    FuelId!val!5)
  (define-fun p@ () Int
    7062)
  (define-fun fuel%vstd!raw_ptr.group_raw_ptr_axioms. () FuelId
    FuelId!val!4)
  (define-fun TYPE%tuple%0. () Type
    Type!val!0)
  (define-fun zero () Fuel
    Fuel!val!0)
  (define-fun CHAR () Type
    Type!val!0)
  (define-fun BOOL () Type
    Type!val!0)
  (define-fun %%global_location_label%%0 () Bool
    false)
  (define-fun STRSLICE () Type
    Type!val!0)
  (define-fun INT () Type
    Type!val!0)
  (define-fun $ () Dcr
    Dcr!val!0)
  (define-fun %%global_location_label%%1 () Bool
    false)
  (define-fun NAT () Type
    Type!val!0)
  (define-fun iLo ((x!0 Int)) Int
    (ite (= x!0 16) (- 32768)
    (ite (= x!0 32) (- 2147483648)
    (ite (= x!0 64) (- 9223372036854775808)
    (ite (= x!0 128) (- 170141183460469231731687303715884105728)
      (- 128))))))
  (define-fun uHi ((x!0 Int)) Int
    (ite (= x!0 16) 65536
    (ite (= x!0 32) 4294967296
    (ite (= x!0 64) 18446744073709551616
    (ite (= x!0 128) 340282366920938463463374607431768211456
      256)))))
  (define-fun EucDiv ((x!0 Int) (x!1 Int)) Int
    1142)
  (define-fun nClip ((x!0 Int)) Int
    (ite (= x!0 1142) 1142
    (ite (= x!0 609) 609
      7062)))
  (define-fun iHi ((x!0 Int)) Int
    (ite (= x!0 16) 32768
    (ite (= x!0 32) 2147483648
    (ite (= x!0 64) 9223372036854775808
    (ite (= x!0 128) 170141183460469231731687303715884105728
      128)))))
  (define-fun fuel_bool_default ((x!0 FuelId)) Bool
    true)
  (define-fun div0 ((x!0 Int) (x!1 Int)) Int
    1142)
  (define-fun Mul ((x!0 Int) (x!1 Int)) Int
    (ite (and (= x!0 1142) (= x!1 558)) 609
      7062))
  (define-fun mod0 ((x!0 Int) (x!1 Int)) Int
    0)
  (define-fun %I ((x!0 Poly)) Int
    0)
  (define-fun NEVER ((x!0 Dcr)) Dcr
    Dcr!val!0)
  (define-fun iInv ((x!0 Int) (x!1 Int)) Bool
    false)
  (define-fun charClip ((x!0 Int)) Int
    0)
  (define-fun MUT_REF ((x!0 Dcr)) Dcr
    Dcr!val!0)
  (define-fun RC ((x!0 Dcr)) Dcr
    Dcr!val!0)
  (define-fun uintand ((x!0 Int) (x!1 Poly) (x!2 Poly)) Int
    0)
  (define-fun charInv ((x!0 Int)) Bool
    false)
  (define-fun %B ((x!0 Poly)) Bool
    false)
  (define-fun check_decrease_int ((x!0 Int) (x!1 Int) (x!2 Bool)) Bool
    false)
  (define-fun closure_req ((x!0 Type) (x!1 Dcr) (x!2 Type) (x!3 Poly) (x!4 Poly)) Bool
    false)
  (define-fun GHOST ((x!0 Dcr)) Dcr
    Dcr!val!0)
  (define-fun check_decrease_height ((x!0 Poly) (x!1 Poly) (x!2 Bool)) Bool
    false)
  (define-fun F ((x!0 fndef)) Poly
    Poly!val!0)
  (define-fun iClip ((x!0 Int) (x!1 Int)) Int
    0)
  (define-fun %Poly%tuple%0. ((x!0 Poly)) tuple%0.
    tuple%0./tuple%0)
  (define-fun req%bad_math!basic. ((x!0 Int) (x!1 Int)) Bool
    false)
  (define-fun fuel_bool ((x!0 FuelId)) Bool
    false)
  (define-fun %F ((x!0 Poly)) fndef
    fndef_singleton)
  (define-fun uintnot ((x!0 Int) (x!1 Poly)) Int
    0)
  (define-fun BOX ((x!0 Dcr)) Dcr
    Dcr!val!0)
  (define-fun SLICE ((x!0 Dcr) (x!1 Type)) Type
    Type!val!0)
  (define-fun height ((x!0 Poly)) Height
    Height!val!0)
  (define-fun uintxor ((x!0 Int) (x!1 Poly) (x!2 Poly)) Int
    0)
  (define-fun uintshr ((x!0 Int) (x!1 Poly) (x!2 Poly)) Int
    0)
  (define-fun Add ((x!0 Int) (x!1 Int)) Int
    0)
  (define-fun const_int ((x!0 Type)) Int
    0)
  (define-fun uClip ((x!0 Int) (x!1 Int)) Int
    0)
  (define-fun fun_from_recursive_field ((x!0 Poly)) Poly
    Poly!val!0)
  (define-fun singular_mod ((x!0 Int) (x!1 Int)) Int
    0)
  (define-fun REF ((x!0 Dcr)) Dcr
    Dcr!val!0)
  (define-fun ARRAY ((x!0 Dcr) (x!1 Type) (x!2 Dcr) (x!3 Type)) Type
    Type!val!0)
  (define-fun ARC ((x!0 Dcr)) Dcr
    Dcr!val!0)
  (define-fun SINT ((x!0 Int)) Type
    Type!val!0)
  (define-fun uintshl ((x!0 Int) (x!1 Poly) (x!2 Poly)) Int
    0)
  (define-fun succ ((x!0 Fuel)) Fuel
    Fuel!val!0)
  (define-fun Poly%tuple%0. ((x!0 tuple%0.)) Poly
    Poly!val!0)
  (define-fun CONST_PTR ((x!0 Dcr)) Dcr
    Dcr!val!0)
  (define-fun ext_eq ((x!0 Bool) (x!1 Type) (x!2 Poly) (x!3 Poly)) Bool
    false)
  (define-fun B ((x!0 Bool)) Poly
    Poly!val!0)
  (define-fun has_type ((x!0 Poly) (x!1 Type)) Bool
    false)
  (define-fun I ((x!0 Int)) Poly
    Poly!val!0)
  (define-fun height_lt ((x!0 Height) (x!1 Height)) Bool
    false)
  (define-fun mk_fun ((x!0 %%Function%%)) %%Function%%
    %%Function%%!val!0)
  (define-fun CONST_INT ((x!0 Int)) Type
    Type!val!0)
  (define-fun as_type ((x!0 Poly) (x!1 Type)) Poly
    Poly!val!0)
  (define-fun uintor ((x!0 Int) (x!1 Poly) (x!2 Poly)) Int
    0)
  (define-fun TRACKED ((x!0 Dcr)) Dcr
    Dcr!val!0)
  (define-fun closure_ens ((x!0 Type)
   (x!1 Dcr)
   (x!2 Type)
   (x!3 Poly)
   (x!4 Poly)
   (x!5 Poly)) Bool
    false)
  (define-fun EucMod ((x!0 Int) (x!1 Int)) Int
    0)
  (define-fun Sub ((x!0 Int) (x!1 Int)) Int
    0)
  (define-fun PTR ((x!0 Dcr) (x!1 Type)) Type
    Type!val!0)
  (define-fun uInv ((x!0 Int) (x!1 Int)) Bool
    false)
  (define-fun UINT ((x!0 Int)) Type
    Type!val!0)
)
