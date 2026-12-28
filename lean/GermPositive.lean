module

public import Isolation

/-! At a real stationary pair the gradient ideal is proper, so a finite
holomorphic local algebra contributes at least one to the multiplicity sum. -/
@[expose] public section
noncomputable section
namespace FivePairs.StationaryLength
open Geometry AnalyticGerm

private theorem dx_complex {p q : Frame} {s t r u : ℝ} (h : dx p q s t r u = 0) :
    dx p q s t (r : ℂ) (u : ℂ) = 0 := by
  simpa [dx] using congrArg Complex.ofReal h

/-- Evaluate a putative expression for one in the gradient ideal at its base point. -/
theorem local_nontrivial {p q : Frame} {s t r u : ℝ} (hz : stationary p q s t r u) :
    Nontrivial (Local p q s t r u) := by
  refine ⟨1, 0, fun h => ?_⟩
  have hmem : (1 : AnalyticGerm.Ring r u) ∈ ideal p q s t r u := by
    rw [← Ideal.Quotient.eq_zero_iff_mem, map_one]
    exact h
  obtain ⟨a, b, he⟩ := Ideal.mem_span_pair.mp hmem
  obtain ⟨a, rfl⟩ := germ_surjective r u a
  obtain ⟨b, rfl⟩ := germ_surjective r u b
  have hd (p q : Frame) (s t : ℝ) (x y : representatives r u) :
      dx p q s t (germ r u x) (germ r u y) = germ r u (dx p q s t x y) := by
    simp only [dx, map_add, map_sub, map_pow, map_mul, germ_real]
  rw [X, Y, hd, hd, ← map_mul, ← map_mul, ← map_add, ← map_one (germ r u)] at he
  have ev := ((germ_eq_iff r u _ _).mp he).eq_of_nhds
  change a.val (r, u) * dx p q s t (r : ℂ) (u : ℂ) +
    b.val (r, u) * dx q p t s (u : ℂ) (r : ℂ) = 1 at ev
  obtain ⟨hx, hy⟩ := (stationary_dx p q s t r u).mp hz
  rw [dx_complex hx, dx_complex hy, mul_zero, mul_zero, add_zero] at ev
  exact zero_ne_one ev

theorem one_le_multiplicity_of_finite {p q : Frame} {s t r u : ℝ}
    (hz : stationary p q s t r u) (hf : Module.Finite ℂ (Local p q s t r u)) :
    1 ≤ multiplicity p q s t r u := by
  let := local_nontrivial hz
  exact Module.finrank_pos

theorem one_le_multiplicity_of_obtuse (bound : ConjectureObtuse)
    {p q : Frame} (ho : Obtuse p q) {s t r u : ℝ} (hs : 0 < s) (ht : 0 < t)
    (hz : stationary p q s t r u) : 1 ≤ multiplicity p q s t r u := by
  obtain ⟨_, hf, _⟩ := bound p q ho s t hs ht
  exact one_le_multiplicity_of_finite hz (hf ⟨(r, u), hz⟩).2

#print axioms FivePairs.StationaryLength.local_nontrivial
#print axioms FivePairs.StationaryLength.one_le_multiplicity_of_finite
#print axioms FivePairs.StationaryLength.one_le_multiplicity_of_obtuse
end FivePairs.StationaryLength
