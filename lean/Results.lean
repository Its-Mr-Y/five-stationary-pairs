module

public import Exact164
public import Threshold
public import NearOpposition
public import OrdinaryPlan
public import CornerEval

/-!
# Unconditional results and the outstanding assumptions

The theorem five_if_remaining is conditional. Its two assumptions are real
inequalities. Reading counts or checking partitions cannot discharge them.
-/

@[expose] public section
noncomputable section
namespace FivePairs.Results
open Geometry Domain LocalLength Cover

/-- A simple choice of planes attains three distinct stationary pairs at
every obtuse angle, simultaneously for every pair of positive scales. -/
theorem three_attained {c : ℝ} (hc : -1 < c) (hu : c < 0) :
    ∃ p q : Frame, Obtuse p q ∧ dot p.u q.u = c ∧
    ∀ s t : ℝ, 0 < s → 0 < t → ∃ pts : Finset (Space × Space), pts.card = 3 ∧
      ∀ u v, (u,v) ∈ pts ↔ Axial.pairAt p q s t u v := by
  have h : 0 < 1-(-c)^2 := by nlinarith
  obtain ⟨p,q,ho,ha,hn,_,hd,_⟩ := symmetric_frames (neg_pos.mpr hu)
    (by linarith) (Real.sqrt_pos.mpr h) (Real.sq_sqrt h.le)
  have he : dot p.u q.m = 0 := by
    rw [dCoeff,hn] at hd
    exact (div_eq_zero_iff.mp hd).resolve_right (Real.sqrt_pos.mpr h).ne'
  let r : Frame := ⟨p.u,q.m,p.uu,q.mm,he⟩
  refine ⟨r,q,ho,?_,fun s t hs ht => Axial.three_pairs (p := r) (q := q) ho q.mu he hs ht⟩
  change dot p.u q.u = c
  exact neg_injective ha

/-- Sharp, all plane orientations, even when the two periapsis distances
are prescribed independently. -/
theorem three_maximum {c s t : ℝ} (hc : -1 < c) (hu : c ≤ -1+1/100000)
    (hs : 0 < s) (ht : 0 < t) :
    (∃ p q : Frame, dot p.u q.u = c ∧ ∃ pts : Finset (Space × Space), pts.card = 3 ∧
      ∀ u v, (u,v) ∈ pts ↔ Axial.pairAt p q s t u v) ∧
    ∀ p q : Frame, dot p.u q.u = c → ∀ (ι : Type) [Fintype ι] (u v : ι → Space),
      (Function.Injective fun i => (u i,v i)) →
      (∀ i, Axial.pairAt p q s t (u i) (v i)) → Fintype.card ι ≤ 3 := by
  have h : c < 0 := by linarith
  obtain ⟨p,q,_,e,H⟩ := three_attained hc h
  refine ⟨⟨p,q,e,H s t hs ht⟩,?_⟩
  intro p q e ι _ u v hi hreal
  have o : Obtuse p q := by rw [Obtuse,e]; exact ⟨hc,h⟩
  exact NearOpposition.three_points p q o (e.trans_le hu) s t hs ht ι u v hi hreal

theorem small_ratio (o : Orbit) (phys : Physical o) (hh : o.h ≤ 1/8)
    (hb : |o.b| ≤ 1/8) (hd : |o.d| ≤ 1) (hw : |o.W| ≤ 1) : Bound o 5 := by
  have sign := Ordinary.small phys.1 phys.2.1 phys.2.2.2.1 hb hd ⟨phys.2.2.2.2.1.le,hh⟩ hw
  intro ι _ r s hi _ _
  exact LocalLength.five o phys.1 phys.2.1 phys.2.2.1 0 sign r s hi

/-- Two full faces have been proved in CornerEval. Six remain. -/
def OtherFaces : Prop :=
  corner0.AtLeaves (Test (face (-1) 0) true) unitBox ∧
  corner1.AtLeaves (Test (face (-1) 1) true) unitBox ∧
  corner2.AtLeaves (Test (face (-1) 2) true) unitBox ∧
  corner4.AtLeaves (Test (face 1 0) true) unitBox ∧
  corner5.AtLeaves (Test (face 1 1) true) unitBox ∧
  corner6.AtLeaves (Test (face 1 2) true) unitBox

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
theorem outstanding :
    (ordinary0.count + Ordinary.pending unitBox ordinary1 = 10037) ∧
    (corner0.count + corner1.count + corner2.count + corner4.count +
     corner5.count + corner6.count = 17952) :=
  ⟨Ordinary.outstanding, by decide +kernel⟩

theorem five_if_remaining (ordinary : Ordinary.Remaining) (corner : OtherFaces) :
    AllLengths 5 ∧ GeometricBound 5 := by
  obtain ⟨h0,h1,h2,h4,h5,h6⟩ := corner
  exact NearOpposition.five_of_signs (Ordinary.restore ordinary)
    ⟨h0,h1,h2,CornerEval.corner3_verified,h4,h5,h6,CornerEval.corner7_verified⟩

#print axioms FivePairs.Results.three_maximum
#print axioms FivePairs.Results.small_ratio
#print axioms FivePairs.Results.outstanding
#check FivePairs.Results.five_if_remaining
#print axioms FivePairs.Results.five_if_remaining

end FivePairs.Results
