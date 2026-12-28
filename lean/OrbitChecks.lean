module

public import FivePairs
public import Compact
public import Construction

@[expose] public section

/-!
Combine the chart calculation of §4 with the root bound of §2.
The sign test is a hypothesis for each fixed projection. The external
verification programs are not called or trusted as Lean proof steps.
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

end FivePairs
