module

public import FaceInputs
public import Expanded

/-!
# Sparse coefficient tables for rescaled leaves

Each positive projection slope needs a single table. For a negative
slope we negate the intervals for d and W and use the same table.
The required table identities concern the full real polynomials,
independently of any assumption about a particular box.
-/

@[expose] public section
namespace FivePairs.Rows
open CornerEval Rescaled

structure Table where
  r1 : List Row
  r2 : List Row
  r3 : List Row
  r4 : List Row
  r5 : List Row

/-- The coefficient at degree 7 is evaluated directly. The other
four rows factor out one copy of the face radius R. -/
def Table.Match (t : Table) (k : ℝ) : Prop :=
  ∀ R A H E d W B : ℝ, B^2=1/2 →
    Expanded.poly1 (R*A) (B+R*E) d (R*H) W k = R * values ⟨R,A,H,E,d,W,B⟩ t.r1 ∧
    Expanded.poly2 (R*A) (B+R*E) d (R*H) W k = values ⟨R,A,H,E,d,W,B⟩ t.r2 ∧
    Expanded.poly3 (R*A) (B+R*E) d (R*H) W k = R * values ⟨R,A,H,E,d,W,B⟩ t.r3 ∧
    Expanded.poly4 (R*A) (B+R*E) d (R*H) W k = R * values ⟨R,A,H,E,d,W,B⟩ t.r4 ∧
    Expanded.poly5 (R*A) (B+R*E) d (R*H) W k = R * values ⟨R,A,H,E,d,W,B⟩ t.r5

def Table.inputs (t : Table) (z : Vars Z) (s : Z) : Inputs :=
  ⟨z.r,s,windows z t.r1,windows z t.r2,windows z t.r3,windows z t.r4,windows z t.r5⟩

theorem Table.bounds {t : Table} {k R A H E d W B n : ℝ} {z : Vars Z} {s : Z}
    (hm : t.Match k) (hv : Inside ⟨R,A,H,E,d,W,B⟩ z) (hs : Covers s (Real.sqrt R))
    (hb : B^2=1/2) (hn : n^2=1-(R*A)^2) (hr : 0 < R) (ha : R*A < 1) (hp : 0 < R*A) :
    Bounds (t.inputs z s) R (Slope.Q (R*A) n (R*H) (B+R*E) d W k) := by
  obtain ⟨h1,h2,h3,h4,h5⟩ := Expanded.coefficients (R*A) n (R*H) (B+R*E) d W k hn ha hp
  obtain ⟨g1,g2,g3,g4,g5⟩ := hm R A H E d W B hb
  unfold Bounds
  rw [h1,h2,h3,h4,h5,g1,g2,g3,g4,g5]
  simp only [mul_div_cancel_left₀ _ hr.ne']
  exact ⟨by rw [Real.sq_sqrt hr.le]; exact hv.r, hs, windows_ok hv t.r1,
    windows_ok hv t.r2, windows_ok hv t.r3, windows_ok hv t.r4, windows_ok hv t.r5⟩

def opposite (z : Vars Z) : Vars Z :=
  { z with d := z.d.times (-1), w := z.w.times (-1) }

theorem opposite_ok {x : Vars ℝ} {z : Vars Z} (hv : Inside x z) :
    Inside ⟨x.r,x.a,x.h,x.e,-x.d,-x.w,x.b⟩ (opposite z) :=
  ⟨hv.r,hv.a,hv.h,hv.e,by simpa [opposite] using hv.d.times (-1),
    by simpa [opposite] using hv.w.times (-1),hv.b⟩

def Table.pass (t : Table) (flip : Bool) (sg : ℤ) (j : ℕ) (box : Cover.Box) : Bool :=
  let z := FaceInputs.vars sg j box
  (t.inputs (if flip then opposite z else z) (FaceInputs.sqrtRadius j box)).check

theorem Table.test {t : Table} {k : ℝ} {flip : Bool} {sg : ℤ} {i j : ℕ} {box : Cover.Box}
    (hm : t.Match k) (hslope : Domain.slope true i = if flip then -k else k)
    (hc : t.pass flip sg j box = true) :
    Domain.Test (Domain.face (sg:ℝ) j) true i box := by
  unfold Table.pass at hc
  refine Rescaled.test ?_ hc
  intro p hin hphys
  obtain ⟨hv,hs⟩ := FaceInputs.sound (sg := sg) (j := j) hin
  let o := Domain.face (sg:ℝ) j p
  change Bounds _ _ (Slope.Q o.a o.n o.h o.b o.d o.W (Domain.slope true i))
  rw [hslope]
  cases flip with
  | false =>
    exact Table.bounds (n := o.n) hm hv hs Geometry.B₀_props.2
      hphys.2.2.2.1 (radius_pos hin hphys) hphys.2.1 hphys.1
  | true =>
    simp only [ite_true, opposite_slope]
    exact Table.bounds (n := o.n) hm (opposite_ok hv) hs Geometry.B₀_props.2
      hphys.2.2.2.1 (radius_pos hin hphys) hphys.2.1 hphys.1

#print axioms FivePairs.Rows.Table.test

/-- Tables for the three positive slopes that occur on the faces.
The slope-zero rows are already available in CornerEval. -/
structure Bank where
  one : Table
  half : Table
  two : Table

structure Bank.Valid (b : Bank) : Prop where
  one : b.one.Match 1
  half : b.half.Match (1/2)
  two : b.two.Match 2

/-- Dispatch using the corner slope ordering of Domain.slope. -/
def Bank.check (b : Bank) (sg : ℤ) (j i : ℕ) (box : Cover.Box) : Bool :=
  match i with
  | 0 => (enclose (FaceInputs.vars sg j box) (FaceInputs.sqrtRadius j box)).check
  | 1 => b.one.pass false sg j box
  | 2 => b.one.pass true sg j box
  | 3 => b.half.pass false sg j box
  | 4 => b.half.pass true sg j box
  | 5 => b.two.pass false sg j box
  | 6 => b.two.pass true sg j box
  | _ => false

theorem Bank.test {b : Bank} {sg : ℤ} {j i : ℕ} {box : Cover.Box}
    (hv : b.Valid) (hc : b.check sg j i box = true) :
    Domain.Test (Domain.face (sg:ℝ) j) true i box := by
  match i with
  | 0 => exact FaceInputs.test_zero hc
  | 1 => exact Table.test (flip := false) hv.one rfl hc
  | 2 => exact Table.test (flip := true) hv.one rfl hc
  | 3 => exact Table.test (flip := false) hv.half rfl hc
  | 4 => exact Table.test (flip := true) hv.half (by norm_num [Domain.slope]) hc
  | 5 => exact Table.test (flip := false) hv.two rfl hc
  | 6 => exact Table.test (flip := true) hv.two rfl hc
  | _+7 => simp [Bank.check] at hc

/-- This tests leaf signs only. Plan.check separately verifies the
partition and excludes exceptional leaves from the corner trees. -/
def Bank.tree (b : Bank) (sg : ℤ) (j : ℕ) (box : Cover.Box) : Cover.Plan → Bool
  | .ordinary i => b.check sg j i box
  | .corner | .collar => false
  | .split i l h => b.tree sg j (Cover.left box i) l && b.tree sg j (Cover.right box i) h

theorem Bank.atLeaves {b : Bank} {sg : ℤ} {j : ℕ} {box : Cover.Box} {p : Cover.Plan}
    (hv : b.Valid) (hc : b.tree sg j box p = true) :
    p.AtLeaves (Domain.Test (Domain.face (sg:ℝ) j) true) box := by
  induction p generalizing box with
  | ordinary i => exact Bank.test (i := i) hv hc
  | corner | collar => simp [tree] at hc
  | split i l h il ih =>
    simp only [tree,Bool.and_eq_true] at hc
    exact ⟨il hc.1,ih hc.2⟩

#print axioms FivePairs.Rows.Bank.atLeaves

open Cover

/-- Only six trees need the generic evaluator. Both E = −1 trees
already have proofs covering the entire face with a single box. -/
theorem Bank.cornerChecks {b : Bank} (hv : b.Valid)
    (h0 : b.tree (-1) 0 unitBox corner0 = true)
    (h1 : b.tree (-1) 1 unitBox corner1 = true)
    (h2 : b.tree (-1) 2 unitBox corner2 = true)
    (h4 : b.tree 1 0 unitBox corner4 = true)
    (h5 : b.tree 1 1 unitBox corner5 = true)
    (h6 : b.tree 1 2 unitBox corner6 = true) : Domain.CornerChecks := by
  refine ⟨?_,?_,?_,corner3_verified,?_,?_,?_,corner7_verified⟩
  · simpa only [Int.cast_neg,Int.cast_one] using Bank.atLeaves hv h0
  · simpa only [Int.cast_neg,Int.cast_one] using Bank.atLeaves hv h1
  · simpa only [Int.cast_neg,Int.cast_one] using Bank.atLeaves hv h2
  · simpa only [Int.cast_one] using Bank.atLeaves hv h4
  · simpa only [Int.cast_one] using Bank.atLeaves hv h5
  · simpa only [Int.cast_one] using Bank.atLeaves hv h6

#print axioms FivePairs.Rows.Bank.cornerChecks

end FivePairs.Rows
