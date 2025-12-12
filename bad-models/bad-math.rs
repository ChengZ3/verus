use vstd::prelude::{verus,nat};
use verus_builtin::{SpecMul,SpecEuclideanDiv};

verus! {

proof fn basic(b: nat, a: nat)
    requires 
        0 < a < 1000,
        0 < b < 1000,
{
    let p = b * a;
    let quotient = p / a;
    assert(quotient * a == p);
    // assert(quotient * a == p) by(nonlinear_arith);
}

fn main() {
}

}
