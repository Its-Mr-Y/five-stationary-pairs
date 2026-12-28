module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF0N136L136 : Done (-1) 0 corner0 136 2 := ⟨by decide +kernel⟩
private theorem RowsF0N136L138 : Done (-1) 0 corner0 138 1 := ⟨by decide +kernel⟩

theorem RowsF0N136 : Done (-1) 0 corner0 136 3 :=
  (Done.join RowsF0N136L136 RowsF0N136L138)

#print axioms FivePairs.CornerBatches.RowsF0N136
end FivePairs.CornerBatches
