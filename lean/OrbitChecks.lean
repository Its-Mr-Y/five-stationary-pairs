module

public import FivePairs
public import Compact
public import Construction
public import NearOpposition
public import Box120
public import Threshold
public import Exact164
public import Rescaled
public import Results
public import PackedBox
public import LoadControls
public import ZeroFaces
public import Nonzero
public import PackedAxis
public import FastInputs
public import CheckSlopes
public import Checker
public import FullPlan

@[expose] public section

/-!
Combine the chart calculation of §4 with the root bound of §2.
The first lemmas take sign tests as hypotheses. Upper and FullPlan
supply closed theorems for all obtuse configurations. The external
verification programs are never trusted as Lean proof steps.
-/

namespace FivePairs

theorem five_of_charts (a b c d e f g h i : ℝ)
    (test : ∀ s : ℝ, (s = 1 ∨ s = -1) → ∀ u ∈ Set.Ico (0 : ℝ) 1,
      Compact.valueChart a b c d e s u ≠ 0 ∨ 0 < Compact.slopeChart a b c d s u) :
    (projection a b c d e f g h i).roots.card ≤ 5 := by
  exact five_of_quintic a b c d e f g h i (Compact.upward_of_charts a b c d e test)

theorem five_of_certificates (a b c d e f g h i : ℝ)
    (plus : Compact.Certified (Compact.valueChart a b c d e 1) (Compact.slopeChart a b c d 1))
    (minus : Compact.Certified (Compact.valueChart a b c d e (-1)) (Compact.slopeChart a b c d (-1))) :
    (projection a b c d e f g h i).roots.card ≤ 5 := by
  exact five_of_quintic a b c d e f g h i (Compact.upward_of_certificates a b c d e plus minus)

#print axioms FivePairs.five_of_quintic
#print axioms FivePairs.five_of_charts
#print axioms FivePairs.five_of_certificates
#print axioms FivePairs.Rescaling.five_of_rescaled
#print axioms FivePairs.Construction.initial_contact
#print axioms FivePairs.Construction.endpoint_unique

#print axioms FivePairs.Domain.nine_points
#print axioms FivePairs.Exact164.simulation
#print axioms FivePairs.Threshold.geometric_maximum
#print axioms FivePairs.Symmetric.five
#print axioms FivePairs.Symmetric.endpoint_length
#print axioms FivePairs.Endpoint.complex_multiplicity
#print axioms FivePairs.Box120.five
#print axioms FivePairs.Cover.ordinary_count
#print axioms FivePairs.Cover.corner_count
#print axioms FivePairs.Rescaled.test
#print axioms FivePairs.NearOpposition.three_points
#print axioms FivePairs.NearOpposition.three_lengths
#check FivePairs.NearOpposition.five_of_signs
#print axioms FivePairs.NearOpposition.five_of_signs

#print axioms FivePairs.Geometry.five_at_angle
#print axioms FivePairs.PackedBox.five
#print axioms FivePairs.Ordinary.verified
#print axioms FivePairs.CornerEval.corner3_verified
#print axioms FivePairs.CornerEval.corner7_verified
#print axioms FivePairs.CornerEval.opposite_slope
#print axioms FivePairs.Bernstein.load_poly
#print axioms FivePairs.Results.three_maximum
#print axioms FivePairs.Results.small_ratio
#print axioms FivePairs.Results.outstanding
#check FivePairs.Results.five_if_remaining
#print axioms FivePairs.Results.five_if_remaining

#print axioms FivePairs.Nonzero.coefficients
#print axioms FivePairs.FaceInputs.sound
#print axioms FivePairs.Scan.size_nonzero
#print axioms FivePairs.Scan.faces
#check FivePairs.Scan.five_if_remaining
#print axioms FivePairs.Scan.five_if_remaining

#print axioms FivePairs.Expanded.coefficients
#print axioms FivePairs.Packed.Axis.checked_of_visit
#print axioms FivePairs.FastInputs.tree_eq
#print axioms FivePairs.CornerTables.valid
#print axioms FivePairs.CornerTables.sound
#print axioms FivePairs.CornerTables.outstanding
#print axioms FivePairs.Clear.identity
#print axioms FivePairs.Checker.test
#print axioms FivePairs.Checker.corners
#check FivePairs.Checker.five_of_execution
#print axioms FivePairs.Checker.five_of_execution
#check FivePairs.CornerTables.five_if_remaining
#print axioms FivePairs.CornerTables.five_if_remaining

#print FivePairs.StationaryLength.ConjectureObtuse
#check FivePairs.original_checks
#check FivePairs.goel_obtuse
#check FivePairs.goel_obtuse_full_plan
#print axioms FivePairs.goel_obtuse
#print axioms FivePairs.obtuse_positive
#check FivePairs.sharp164
#print axioms FivePairs.sharp164
#print axioms FivePairs.goel_obtuse_full_plan
#print axioms FivePairs.original_checks
#print axioms FivePairs.all_signs
#print axioms FivePairs.five_full_plan
#print axioms FivePairs.obtuse_multiplicity
#print axioms FivePairs.obtuse_pairs
#print axioms FivePairs.obtuse_five
#print axioms FivePairs.ChartData.ordinary
#print axioms FivePairs.Reachable.rescaled
#print axioms FivePairs.ExtraFaces.complete
#print axioms FivePairs.ExtraFaces.allCorners
#print axioms FivePairs.ExtraFaces.count2
#print axioms FivePairs.ExtraFaces.count6
#print axioms FivePairs.StationaryLength.of_lengths
#print axioms FivePairs.StationaryLength.isolated_of_finite
#print axioms FivePairs.StationaryLength.double_ideal

end FivePairs
