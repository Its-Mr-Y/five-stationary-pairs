module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF4N0L0 : Done (1) 0 corner4 0 2 := ⟨by decide +kernel⟩
private theorem RowsF4N0L2 : Done (1) 0 corner4 2 2 := ⟨by decide +kernel⟩
private theorem RowsF4N0L4 : Done (1) 0 corner4 4 2 := ⟨by decide +kernel⟩
private theorem RowsF4N0L6 : Done (1) 0 corner4 6 2 := ⟨by decide +kernel⟩

theorem RowsF4N0 : Done (1) 0 corner4 0 8 :=
  (Done.join (Done.join RowsF4N0L0 RowsF4N0L2) (Done.join RowsF4N0L4 RowsF4N0L6))

#print axioms FivePairs.CornerBatches.RowsF4N0
end FivePairs.CornerBatches
