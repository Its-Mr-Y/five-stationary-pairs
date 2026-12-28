module

public import FaceSum
meta import FaceSum
meta import Lean.Elab.Term
meta import Lean.Elab.BuiltinTerm

/-!
# Specialization of the E = 1 coefficient sums

There are just eleven different W,d power products in either table.
Convert each to four natural numbers before applying the signed table
multipliers. Share the remaining monomials across all five sums by using
literal exponents. Fold denominator padding into each literal multiplier.
The elaborator only proposes terms; their equality to the recursive
checker is proved for arbitrary interval inputs, not just the boxes used.

Use `decide +kernel` on `SumSpeed.batch`, then transfer with `batch_eq`.
Equivalently use `test_eq` to rewrite any existing `FaceSum.test` slice.
The traversal and the final rescaled sign test are unchanged.
-/
namespace FivePairs.SumSpeed
open CornerEval Rescaled Cover
open FaceSum (Acc single powers coeff S degree)

@[expose] public section

def lanes (z : Vars Z) (w d : ℕ) : Acc :=
  let c := powZ z.w w * powZ z.d d
  ⟨c.lo.toNat, (-c.lo).toNat, c.hi.toNat, (-c.hi).toNat⟩

def mono (z : Vars Z) (p : Z → ℤ) (b h a r : ℕ) : ℕ :=
  (p z.b).toNat^b * (p z.h).toNat^h * (p z.a).toNat^a * (p z.r).toNat^r

/-- Keep the operators abstract while checking the unrolling by conversion.
This stops reduction from descending into long symbolic additions. `out`
instantiates them with the kernel primitives only for closed computation. -/
abbrev Op := ℕ → ℕ → ℕ

def term (mul : Op) (z : Vars Z) (t : Row) : Acc :=
  let c := lanes z t.w t.d
  let a := mono z Z.lo t.b t.h t.a t.r
  let b := mono z Z.hi t.b t.h t.a t.r
  let n := t.m.natAbs * S^(21-degree t)
  if 0 ≤ t.m then
    ⟨mul (mul n c.lp) a, mul (mul n c.ln) b, mul (mul n c.hp) b, mul (mul n c.hn) a⟩
  else
    ⟨mul (mul n c.hn) a, mul (mul n c.hp) b, mul (mul n c.ln) b, mul (mul n c.lp) a⟩

private theorem scaleNat (m x : ℤ) (hm : 0 ≤ m) :
    (m*x).toNat = m.natAbs * x.toNat := by
  by_cases hx : 0 ≤ x
  · rw [Int.toNat_mul hm hx, show m.toNat = m.natAbs by omega]
  · rw [Int.toNat_of_nonpos (mul_nonpos_of_nonneg_of_nonpos hm (le_of_not_ge hx)),
      Int.toNat_of_nonpos (le_of_not_ge hx), Nat.mul_zero]

private theorem scaleNeg (m x : ℤ) (hm : ¬ 0 ≤ m) :
    (m*x).toNat = m.natAbs * (-x).toNat := by
  simpa only [neg_mul_neg, Int.natAbs_neg] using scaleNat (-m) (-x) (by omega)

private theorem term_eq (z : Vars Z) (t : Row) : term (· * ·) z t = single t z := by
  unfold term lanes single powers coeff mono Z.times
  by_cases hm : 0 ≤ t.m
  · simp only [hm, ite_true, ← mul_neg, scaleNat _ _ hm]
    congr 1 <;> ac_rfl
  · simp only [hm, ite_false, ← mul_neg, scaleNeg _ _ hm, neg_neg]
    congr 1 <;> ac_rfl

def combine (add : Op) (x y : Acc) : Acc :=
  ⟨add x.lp y.lp, add x.ln y.ln, add x.hp y.hp, add x.hn y.hn⟩

def collect (add mul : Op) (z : Vars Z) : List Row → Acc
  | [] => ⟨0,0,0,0⟩
  | t :: ts => combine add (term mul z t) (collect add mul z ts)

theorem collect_eq (z : Vars Z) (ts : List Row) :
    collect (· + ·) (· * ·) z ts = FaceSum.sum z ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih => rw [collect,FaceSum.sum,term_eq,ih]; rfl

end

-- The three bound variables are `add`, `mul`, `z` (indices 2, 1, 0).
-- Negative multipliers reverse the lane order. The power endpoints are
-- fixed per lane: lower, upper, upper, lower, independently of this swap.
open Lean Elab Term in
private meta def unroll (one : Bool) (i : Nat) : TermElabM Expr := do
  let t := if one then Rows.One.table else Rows.Half.table
  let rows := match i with
    | 1 => t.r1
    | 2 => t.r2
    | 3 => t.r3
    | 4 => t.r4
    | _ => t.r5
  let z := mkBVar 0
  let lit := mkRawNatLit
  let mul := mkApp2 (mkBVar 1)
  let add := mkApp2 (mkBVar 2)
  let mut sums := Array.replicate 4 (lit 0)
  let proj := #[``Acc.lp,``Acc.ln,``Acc.hp,``Acc.hn]
  for r in rows.reverse do
    let c := mkApp3 (mkConst ``lanes) z (lit r.w) (lit r.d)
    let n := lit (r.m.natAbs * S^(21-degree r))
    for j in [:4] do
      let p := if j == 0 || j == 3 then ``Z.lo else ``Z.hi
      let a := mkApp6 (mkConst ``mono) z (mkConst p) (lit r.b) (lit r.h) (lit r.a) (lit r.r)
      let q := mkApp (mkConst proj[if 0 ≤ r.m then j else 3-j]!) c
      sums := sums.set! j (add (mul (mul n q) a) sums[j]!)
  return mkLambda `add .default (mkConst ``Op) <| mkLambda `mul .default (mkConst ``Op) <|
    mkLambda `z .default (mkApp (mkConst ``Vars) (mkConst ``Z))
    (mkAppN (mkConst ``Acc.mk) sums)

elab "sum_unroll% " a:num i:num : term => unroll (a.getNat == 1) i.getNat

@[expose] public section
set_option maxRecDepth 16384
set_option maxHeartbeats 3000000

abbrev Code := Op → Op → Vars Z → Acc

def out (u : Code) (z : Vars Z) : Z := (u Nat.add Nat.mul z).toZ

private theorem freeze_eq {u : Code} {ts : List Row}
    (h : ∀ a m z, u a m z = collect a m z ts) (z : Vars Z) :
    out u z = (FaceSum.sum z ts).toZ :=
  congrArg Acc.toZ ((h Nat.add Nat.mul z).trans (collect_eq z ts))

def one1 : Code := sum_unroll% 1 1
private theorem one1_eq (z : Vars Z) : out one1 z = (FaceSum.sum z Rows.One.group1).toZ :=
  freeze_eq (u := one1) (ts := Rows.One.group1) (fun _ _ _ => rfl) z

def one2 : Code := sum_unroll% 1 2
private theorem one2_eq (z : Vars Z) : out one2 z = (FaceSum.sum z Rows.One.group2).toZ :=
  freeze_eq (u := one2) (ts := Rows.One.group2) (fun _ _ _ => rfl) z

def one3 : Code := sum_unroll% 1 3
private theorem one3_eq (z : Vars Z) : out one3 z = (FaceSum.sum z Rows.One.group3).toZ :=
  freeze_eq (u := one3) (ts := Rows.One.group3) (fun _ _ _ => rfl) z

def one4 : Code := sum_unroll% 1 4
private theorem one4_eq (z : Vars Z) : out one4 z = (FaceSum.sum z Rows.One.group4).toZ :=
  freeze_eq (u := one4) (ts := Rows.One.group4) (fun _ _ _ => rfl) z

def one5 : Code := sum_unroll% 1 5
private theorem one5_eq (z : Vars Z) : out one5 z = (FaceSum.sum z Rows.One.group5).toZ :=
  freeze_eq (u := one5) (ts := Rows.One.group5) (fun _ _ _ => rfl) z

def oneInputs (z : Vars Z) (s : Z) : Inputs :=
  ⟨z.r, s, out one1 z, out one2 z, out one3 z, out one4 z, out one5 z⟩

theorem oneInputs_eq (z : Vars Z) (s : Z) :
    oneInputs z s = FaceSum.inputs Rows.One.table z s := by
  rw [oneInputs,one1_eq,one2_eq,one3_eq,one4_eq,one5_eq]
  rfl

def half1 : Code := sum_unroll% 2 1
private theorem half1_eq (z : Vars Z) : out half1 z = (FaceSum.sum z Rows.Half.group1).toZ :=
  freeze_eq (u := half1) (ts := Rows.Half.group1) (fun _ _ _ => rfl) z

def half2 : Code := sum_unroll% 2 2
private theorem half2_eq (z : Vars Z) : out half2 z = (FaceSum.sum z Rows.Half.group2).toZ :=
  freeze_eq (u := half2) (ts := Rows.Half.group2) (fun _ _ _ => rfl) z

def half3 : Code := sum_unroll% 2 3
private theorem half3_eq (z : Vars Z) : out half3 z = (FaceSum.sum z Rows.Half.group3).toZ :=
  freeze_eq (u := half3) (ts := Rows.Half.group3) (fun _ _ _ => rfl) z

def half4 : Code := sum_unroll% 2 4
private theorem half4_eq (z : Vars Z) : out half4 z = (FaceSum.sum z Rows.Half.group4).toZ :=
  freeze_eq (u := half4) (ts := Rows.Half.group4) (fun _ _ _ => rfl) z

def half5 : Code := sum_unroll% 2 5
private theorem half5_eq (z : Vars Z) : out half5 z = (FaceSum.sum z Rows.Half.group5).toZ :=
  freeze_eq (u := half5) (ts := Rows.Half.group5) (fun _ _ _ => rfl) z

def halfInputs (z : Vars Z) (s : Z) : Inputs :=
  ⟨z.r, s, out half1 z, out half2 z, out half3 z, out half4 z, out half5 z⟩

theorem halfInputs_eq (z : Vars Z) (s : Z) :
    halfInputs z s = FaceSum.inputs Rows.Half.table z s := by
  rw [halfInputs,half1_eq,half2_eq,half3_eq,half4_eq,half5_eq]
  rfl

def test (sg : ℤ) (u : CornerBatches.Cell) : Bool :=
  let z := FaceInputs.vars sg 2 u.2
  ((if u.1 = 2 then oneInputs else halfInputs)
    (if u.1 = 3 then z else Rows.opposite z) (FaceInputs.sqrtRadius 2 u.2)).check

theorem test_eq (sg : ℤ) : test sg = FaceSum.test sg := by
  funext u
  unfold test FaceSum.test
  by_cases h : u.1 = 2
  · simp only [h, ite_true, oneInputs_eq]
  · simp only [h, ite_false, halfInputs_eq]

theorem atLeaf {sg : ℤ} {i : ℕ} {box : Box} (hc : test sg (i,box) = true) :
    CornerTables.rest (sg:ℝ) 2 i box := by
  rw [test_eq] at hc
  exact FaceSum.atLeaf hc

def batch (sg : ℤ) (p : Plan) (i n : ℕ) : Bool :=
  (((CornerBatches.todo unitBox p).drop i).take n).all (test sg)

theorem batch_eq (sg : ℤ) (p : Plan) (i n : ℕ) : batch sg p i n = FaceSum.batch sg p i n := by
  rw [batch,test_eq,FaceSum.batch]

theorem cover {sg : ℤ} (p : Plan) (b : Box)
    (ok : (CornerBatches.todo b p).all (test sg) = true) :
    p.AtLeaves (CornerTables.rest sg 2) b := by
  rw [test_eq] at ok
  exact FaceSum.cover p b ok

set_option maxRecDepth 65536 in
set_option maxHeartbeats 50000000 in
/-- A four-cell regression check in the original checker's statement. -/
theorem firstFour : FaceSum.batch (-1) corner2 0 4 = true := by
  rw [← batch_eq]
  decide +kernel

#print axioms FivePairs.SumSpeed.test_eq
#print axioms FivePairs.SumSpeed.cover
#print axioms FivePairs.SumSpeed.firstFour
end
end FivePairs.SumSpeed
