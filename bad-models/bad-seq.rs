use vstd::prelude::{verus,Seq,int,old};
use verus_builtin::SpecOrd;
use vstd::view::View;

verus! {

spec fn sorted(v: Seq<u32>) -> bool {
    forall |i:int, j:int| 0 <= i <= j < v.len() ==> v[i] <= v[j]
}

spec fn upper_bound(v: Seq<u32>, bound:u32) -> bool {
    forall |i:int| 0 <= i < v.len() ==> v[i] <= bound
}

fn vec_sorted_after_push(v: &mut Vec<u32>, value: u32)
    requires
        old(v).len() < 20,
        old(v).len() > 5,
        sorted(old(v).view()),
        upper_bound(old(v).view(), 10),  // all elts are < 10
    ensures
        sorted(v@),
{
    proof {
        let old_len = v.len();
    }
    v.push(11);
    v.push(11254);
    v.push(123);
}

fn main() {
}

} // verus
