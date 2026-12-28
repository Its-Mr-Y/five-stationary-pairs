module

public import GermPositive
public import Exact164

/-! The exact simulation attains the obtuse bound, counting with or without multiplicity. -/
@[expose] public section
noncomputable section
namespace FivePairs.StationaryLength

/-- At the simulation inputs, five geometric pairs force both counts to be five. -/
theorem sharp164_of_obtuse (bound : ConjectureObtuse) :
    ∃ (p q : Geometry.Frame) (h : ℝ), Geometry.Obtuse p q ∧
      Real.arccos (Geometry.dot p.u q.u) = 164.2 * Real.pi / 180 ∧
      0 < h ∧ h^2 = 0.6494095520738123 ∧
      ∃ inst : Fintype (Pairs p q 1 h), letI := inst;
        Fintype.card (Pairs p q 1 h) = 5 ∧ M p q 1 h = 5 := by
  obtain ⟨p, q, h, ho, hang, hh, hsq, ⟨pts, hcard, hpts⟩, _⟩ := Exact164.simulation
  obtain ⟨inst, _, hM⟩ := bound p q ho 1 h zero_lt_one hh
  let f : Pairs p q 1 h → ↥pts := fun z =>
    ⟨(Geometry.point p 1 z.val.1, Geometry.point q h z.val.2),
      (hpts _ _).mpr ⟨_, _, rfl, rfl, z.property⟩⟩
  have hsurj : Function.Surjective f := by
    rintro ⟨⟨u, v⟩, huv⟩
    obtain ⟨x, y, rfl, rfl, hz⟩ := (hpts u v).mp huv
    exact ⟨⟨(x, y), hz⟩, rfl⟩
  have hlower : 5 ≤ Fintype.card (Pairs p q 1 h) := by
    simpa only [Fintype.card_coe, hcard] using Fintype.card_le_of_surjective f hsurj
  have hcount : Fintype.card (Pairs p q 1 h) ≤ M p q 1 h := by
    calc
      _ = ∑ _z : Pairs p q 1 h, (1 : ℕ) := by simp
      _ ≤ M p q 1 h := Finset.sum_le_sum fun z _ =>
        one_le_multiplicity_of_obtuse bound ho zero_lt_one hh z.property
  exact ⟨p, q, h, ho, hang, hh, hsq, inst, le_antisymm (hcount.trans hM) hlower,
    le_antisymm hM (hlower.trans hcount)⟩

#print axioms FivePairs.StationaryLength.sharp164_of_obtuse
end FivePairs.StationaryLength
