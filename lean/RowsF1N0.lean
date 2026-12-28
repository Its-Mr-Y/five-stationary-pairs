module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF1N0L0 : Done (-1) 1 corner1 0 2 := ⟨by decide +kernel⟩
private theorem RowsF1N0L2 : Done (-1) 1 corner1 2 2 := ⟨by decide +kernel⟩
private theorem RowsF1N0L4 : Done (-1) 1 corner1 4 2 := ⟨by decide +kernel⟩
private theorem RowsF1N0L6 : Done (-1) 1 corner1 6 2 := ⟨by decide +kernel⟩

theorem RowsF1N0 : Done (-1) 1 corner1 0 8 :=
  (Done.join (Done.join RowsF1N0L0 RowsF1N0L2) (Done.join RowsF1N0L4 RowsF1N0L6))

#print axioms FivePairs.CornerBatches.RowsF1N0
end FivePairs.CornerBatches
