module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF5N0L0 : Done (1) 1 corner5 0 2 := ⟨by decide +kernel⟩
private theorem RowsF5N0L2 : Done (1) 1 corner5 2 2 := ⟨by decide +kernel⟩
private theorem RowsF5N0L4 : Done (1) 1 corner5 4 2 := ⟨by decide +kernel⟩
private theorem RowsF5N0L6 : Done (1) 1 corner5 6 2 := ⟨by decide +kernel⟩

theorem RowsF5N0 : Done (1) 1 corner5 0 8 :=
  (Done.join (Done.join RowsF5N0L0 RowsF5N0L2) (Done.join RowsF5N0L4 RowsF5N0L6))

#print axioms FivePairs.CornerBatches.RowsF5N0
end FivePairs.CornerBatches
