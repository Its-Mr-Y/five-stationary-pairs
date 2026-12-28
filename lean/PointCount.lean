module

public import Cubic
public import FivePairs
public import Mathlib.Tactic.FieldSimp

/-! Evaluation on finite sets of points. The projection t may repeat. -/
@[expose] public section
noncomputable section
namespace FivePairs.Cubic
open Polynomial Matrix

variable {ι : Type} [Fintype ι]

theorem generated_points (t v : ι → ℝ)
    (inj : Function.Injective fun i => (t i,v i)) : Generated t v := by
  classical
  intro P constants add mulT mulV x
  have hδ (i : ι) (s : Finset ι) (hi : i ∉ s) :
      ∃ y : ι → ℝ, y i = 1 ∧ (∀ j ∈ s, y j = 0) ∧ ∀ r : ℝ, P (r • y) := by
    induction s using Finset.induction_on with
    | empty =>
      refine ⟨1, rfl, by simp, fun r => ?_⟩
      convert constants r using 1
      ext k
      simp
    | @insert j s _ ih =>
      rw [Finset.mem_insert, not_or] at hi
      obtain ⟨y, hy, hzero, hyP⟩ := ih hi.2
      obtain ⟨w, hw, hp⟩ : ∃ w : ι → ℝ, w i ≠ w j ∧ (∀ f, P f → P (w*f)) := by
        by_cases h : t i = t j
        · exact ⟨v, fun e => hi.1 (inj (Prod.ext h e)), mulV⟩
        · exact ⟨t, h, mulT⟩
      refine ⟨fun k => ((w k-w j)/(w i-w j))*y k, ?_, ?_, ?_⟩
      · simp [hy, div_self (sub_ne_zero.mpr hw)]
      · intro k hk
        rcases Finset.mem_insert.mp hk with rfl | hk
        · simp
        · simp [hzero k hk]
      · intro r
        convert add _ _ (hp _ (hyP (r/(w i-w j)))) (hyP (-w j*r/(w i-w j))) using 1
        ext k
        simp
        ring
  have hsingle (i : ι) : P (Pi.single i (x i)) := by
    obtain ⟨y, hy, hz, hp⟩ := hδ i (Finset.univ.erase i) (Finset.notMem_erase _ _)
    convert hp (x i) using 1
    ext j
    by_cases h : j = i
    · subst j; simp [hy]
    · simp [Pi.single_eq_of_ne h, hz j (by simp [h])]
  have hsum (s : Finset ι) : P (∑ i ∈ s, Pi.single i (x i)) := by
    induction s using Finset.induction_on with
    | empty => simpa using constants 0
    | @insert i s hi ih =>
      rw [Finset.sum_insert hi]
      exact add _ _ (hsingle i) ih
  convert hsum Finset.univ using 1
  ext i
  simp [Finset.sum_apply, Pi.single_apply]

theorem split_points [DecidableEq ι] (t : ι → ℝ) :
    (Algebra.leftMulMatrix (Pi.basisFun ℝ ι) t).charpoly.Splits := by
  have he : Algebra.leftMulMatrix (Pi.basisFun ℝ ι) t = Matrix.diagonal t := by
    apply Matrix.ext
    intro i j
    by_cases h : i = j
    · subst j
      simp [Algebra.leftMulMatrix_eq_repr_mul, Pi.basisFun_apply]
    · simp [Algebra.leftMulMatrix_eq_repr_mul, Pi.basisFun_apply, h]
  rw [he, charpoly_diagonal]
  exact Splits.prod (fun _ _ => Splits.X_sub_C _)

/-- Count distinct pairs even when a projection collision occurs. -/
theorem points_le (t v : ι → ℝ) (inj : Function.Injective fun i => (t i,v i))
    (f g : Coeff) (hf : cubic t v f = 0) (hg : cubic t v g = 0)
    (r : ℝ[X]) (hr : r * g 3 = 1) (hne : (bez f g).det ≠ 0) :
    Fintype.card ι ≤ (bez f g).det.roots.card := by
  classical
  simpa using projected (Pi.basisFun ℝ ι) t v (generated_points t v inj)
    (split_points t) f g hf hg r hr hne

#print axioms FivePairs.Cubic.points_le
end FivePairs.Cubic
