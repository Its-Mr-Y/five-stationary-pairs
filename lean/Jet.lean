module

public import Multiplicity
public import CollarGraph
import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.Tactic.LinearCombination

/-! Elimination in the local algebra of a stationary point.
The coordinate frame consists of the elimination direction e
and the tangent t to its zero graph. -/

@[expose] public section
noncomputable section
namespace FivePairs.Jet
open LocalLength Collar

variable {B : Type} [CommRing B] [Algebra ℝ B]

private theorem unit_add {a : ℝ} (h : a ≠ 0) {v : B} (hv : IsNilpotent v) (c : B) :
    IsUnit (algebraMap ℝ B a + v*c) :=
  ((Commute.all v c).isNilpotent_mul_right hv).isUnit_add_left_of_commute
    ((isUnit_iff_ne_zero.mpr h).map _) (Commute.all _ _)

omit [Algebra ℝ B] in
private theorem cancel {x y : B} (h : IsUnit y) (he : x*y=0) : x=0 :=
  h.mul_right_cancel (he.trans (zero_mul y).symm)

/-- A simple transverse equation removes u. The remaining order is
controlled exactly by the first three coefficients in v. -/
theorem jet {a g l m f : ℝ} (ha : 0 < a) (hf : 2*g^2 < f*a)
    {u v : B} (hu : IsNilpotent u) (hv : IsNilpotent v) (c d j p q : B)
    (he : u*(algebraMap ℝ B a + (u*c+v*d)) +
      v^2*(algebraMap ℝ B g + v*j) = 0)
    (ht : v*algebraMap ℝ B l + v^2*algebraMap ℝ B m + v^3*algebraMap ℝ B f +
      u*v*algebraMap ℝ B (2*g) + u^2*p + u*v^2*q = 0) :
    u = algebraMap ℝ B (-g/a)*v^2 ∧
    (l ≠ 0 → v = 0) ∧ (l = 0 → m ≠ 0 → v^2 = 0) ∧ v^3 = 0 := by
  let ι := algebraMap ℝ B
  have hunit : IsUnit (ι a) := (isUnit_iff_ne_zero.mpr ha.ne').map _
  have hnil := (Commute.all _ _).isNilpotent_add
    ((Commute.all u c).isNilpotent_mul_right hu) ((Commute.all v d).isNilpotent_mul_right hv)
  have hden := hnil.isUnit_add_left_of_commute hunit (Commute.all _ _)
  obtain ⟨z, hz⟩ := hden.exists_right_inv
  let b := -(ι g + v*j)*z
  have hb : u = v^2*b := by
    apply hden.mul_right_cancel
    have hw : b * (ι a + (u*c + v*d)) = -(ι g + v*j) := by
      unfold b
      rw [mul_assoc, mul_comm z, hz, mul_one]
    rw [mul_assoc, hw]
    change u*(ι a + (u*c+v*d)) + v^2*(ι g + v*j) = 0 at he
    linear_combination he
  let w := ι a⁻¹ * (-j - b*(v*b*c+d))
  have hinv : ι a * ι a⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel₀ ha.ne', map_one]
  have hga : ι a * ι (-g/a) = -ι g := by
    rw [← map_mul, mul_div_cancel₀ _ ha.ne', map_neg]
  have hu' : u = v^2*(ι (-g/a) + v*w) := by
    apply hunit.mul_left_cancel
    unfold w
    rw [hb] at he ⊢
    change v^2*b*(ι a + (v^2*b*c+v*d)) + v^2*(ι g+v*j) = 0 at he
    linear_combination he - v^2*hga - v^3*(-j-b*(v*b*c+d))*hinv
  let R := ι (-g/a) + v*w
  let M := ι (2*g)*w + R^2*p + R*q
  let L := f + 2*g*(-g/a)
  have hL : L ≠ 0 := by
    unfold L
    apply ne_of_gt
    field_simp
    linarith only [hf]
  have heq : v * (ι l + v * (ι m + v * (ι L + v*M))) = 0 := by
    change u = v^2*R at hu'
    rw [hu'] at ht
    unfold M L R
    change v*ι l + v^2*ι m + v^3*ι f + v^2*(ι (-g/a)+v*w)*v*ι (2*g) +
      (v^2*(ι (-g/a)+v*w))^2*p + v^2*(ι (-g/a)+v*w)*v^2*q = 0 at ht
    rw [map_add, map_mul ι (2*g)]
    linear_combination ht
  have h1 (hl : l ≠ 0) : v = 0 := cancel (unit_add hl hv _) heq
  have h2 (hl : l = 0) (hm : m ≠ 0) : v^2 = 0 := by
    rw [hl,map_zero,zero_add,← mul_assoc,← pow_two] at heq
    exact cancel (unit_add hm hv _) heq
  have h3 : v^3 = 0 := by
    by_cases hl : l = 0
    · by_cases hm : m = 0
      · rw [hl,hm,map_zero,zero_add,zero_add,← mul_assoc,← mul_assoc,← pow_two,← pow_succ] at heq
        exact cancel (unit_add hL hv _) heq
      · rw [pow_succ,h2 hl hm,zero_mul]
    · rw [h1 hl]; norm_num
  refine ⟨?_,h1,h2,h3⟩
  rw [hu',mul_add,← mul_assoc,← pow_succ,h3,zero_mul,add_zero,mul_comm]

#print axioms FivePairs.Jet.jet
end FivePairs.Jet
