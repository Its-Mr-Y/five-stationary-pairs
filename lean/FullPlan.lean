module

public import ExtraAll
public import Upper

/-!
Apply the earlier conditional theorem to the entire original checklist.
This route also computes the signs on the parts of the two E=1 faces
which cannot be needed by the original exceptional region.
-/
@[expose] public section
namespace FivePairs
open Cover Domain

theorem ordinary_remaining : Ordinary.Remaining := by
  refine ⟨ChartData.ordinary.1,?_⟩
  suffices ∀ (t : Plan) (b : Box), t.AtLeaves (Test (regular (-1)) false) b →
      t.AtLeaves (fun k c => Ordinary.accepts k c = false →
        Test (regular (-1)) false k c) b from this _ _ ChartData.ordinary.2
  intro t
  induction t with
  | ordinary k => exact fun _ h _ => h
  | corner | collar => exact fun _ _ => trivial
  | split i l r hl hr => exact fun _ h => ⟨hl _ h.1, hr _ h.2⟩

theorem original_count :
    (ordinary0.count + Ordinary.pending unitBox ordinary1) +
      (CornerTables.count corner0 + CornerTables.count corner1 +
       CornerTables.count corner2 + CornerTables.count corner4 +
       CornerTables.count corner5 + CornerTables.count corner6) = 27708 := by
  rw [Ordinary.outstanding, CornerTables.outstanding]

theorem original_checks : Ordinary.Remaining ∧ CornerTables.Remaining :=
  ⟨ordinary_remaining, ExtraFaces.complete⟩

theorem all_signs : NormalChecks ∧ CornerChecks :=
  ⟨ChartData.ordinary, ExtraFaces.allCorners⟩

theorem five_full_plan : AllLengths 5 ∧ GeometricBound 5 :=
  CornerTables.five_if_remaining original_checks.1 original_checks.2

theorem goel_obtuse_full_plan : StationaryLength.ConjectureObtuse :=
  StationaryLength.from_total (StationaryLength.of_lengths five_full_plan.1)

#print axioms FivePairs.original_count
#check FivePairs.original_checks
#print axioms FivePairs.original_checks
#print axioms FivePairs.all_signs
#print axioms FivePairs.five_full_plan
#check FivePairs.goel_obtuse_full_plan
#print axioms FivePairs.goel_obtuse_full_plan
end FivePairs
