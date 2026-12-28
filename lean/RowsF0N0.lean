module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF0N0L0 : Done (-1) 0 corner0 0 2 := ⟨by decide +kernel⟩
private theorem RowsF0N0L2 : Done (-1) 0 corner0 2 2 := ⟨by decide +kernel⟩
private theorem RowsF0N0L4 : Done (-1) 0 corner0 4 2 := ⟨by decide +kernel⟩
private theorem RowsF0N0L6 : Done (-1) 0 corner0 6 2 := ⟨by decide +kernel⟩

theorem RowsF0N0 : Done (-1) 0 corner0 0 8 :=
  (Done.join (Done.join RowsF0N0L0 RowsF0N0L2) (Done.join RowsF0N0L4 RowsF0N0L6))

#print axioms FivePairs.CornerBatches.RowsF0N0
end FivePairs.CornerBatches
