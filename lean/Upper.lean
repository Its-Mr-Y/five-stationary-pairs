module

public import GermSharp
public import OrdinaryAll
public import RescaledAll

/-! The obtuse-angle upper bound, including stationary pairs with
coincident projections. No external replay hypothesis remains. -/
@[expose] public section
namespace FivePairs
open Domain

theorem obtuse_five : AllLengths 5 ∧ GeometricBound 5 :=
  Reachable.five_of_ordinary ChartData.ordinary

theorem obtuse_lengths : AllLengths 5 := obtuse_five.1

theorem obtuse_pairs : GeometricBound 5 := obtuse_five.2

/-- Arbitrary positive scales, holomorphic intersection multiplicities
in the original parameters, including degenerate stationary pairs. -/
theorem obtuse_multiplicity : StationaryLength.TotalBound 5 :=
  StationaryLength.of_lengths obtuse_lengths

/-- The open obtuse range of Goel's Conjecture 6.2, with explicit
complex isolation, finiteness and the bound on the entire sum M. -/
theorem goel_obtuse : StationaryLength.ConjectureObtuse :=
  StationaryLength.from_total obtuse_multiplicity

/-- Every real stationary pair makes a positive contribution to M. -/
theorem obtuse_positive {p q : Geometry.Frame} (ho : Geometry.Obtuse p q)
    {s t r u : ℝ} (hs : 0 < s) (ht : 0 < t) (hz : Geometry.stationary p q s t r u) :
    1 ≤ StationaryLength.multiplicity p q s t r u :=
  StationaryLength.one_le_multiplicity_of_obtuse goel_obtuse ho hs ht hz

/-- The exact simulation example attains both upper bounds. -/
theorem sharp164 :
    ∃ (p q : Geometry.Frame) (h : ℝ), Geometry.Obtuse p q ∧
      Real.arccos (Geometry.dot p.u q.u) = 164.2 * Real.pi / 180 ∧
      0 < h ∧ h^2 = 0.6494095520738123 ∧
      ∃ inst : Fintype (StationaryLength.Pairs p q 1 h), letI := inst;
        Fintype.card (StationaryLength.Pairs p q 1 h) = 5 ∧ StationaryLength.M p q 1 h = 5 :=
  StationaryLength.sharp164_of_obtuse goel_obtuse

#check FivePairs.sharp164
#print axioms FivePairs.sharp164
#print axioms FivePairs.obtuse_positive
#print FivePairs.StationaryLength.ConjectureObtuse
#check FivePairs.goel_obtuse
#print axioms FivePairs.goel_obtuse
#print axioms FivePairs.obtuse_multiplicity
#check FivePairs.obtuse_five
#print axioms FivePairs.obtuse_five
#print axioms FivePairs.obtuse_lengths
#print axioms FivePairs.obtuse_pairs
end FivePairs
