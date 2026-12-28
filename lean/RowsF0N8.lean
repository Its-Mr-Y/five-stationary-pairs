module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF0N8L8 : Done (-1) 0 corner0 8 2 := ⟨by decide +kernel⟩
private theorem RowsF0N8L10 : Done (-1) 0 corner0 10 2 := ⟨by decide +kernel⟩
private theorem RowsF0N8L12 : Done (-1) 0 corner0 12 2 := ⟨by decide +kernel⟩
private theorem RowsF0N8L14 : Done (-1) 0 corner0 14 2 := ⟨by decide +kernel⟩
private theorem RowsF0N8L16 : Done (-1) 0 corner0 16 2 := ⟨by decide +kernel⟩
private theorem RowsF0N8L18 : Done (-1) 0 corner0 18 2 := ⟨by decide +kernel⟩
private theorem RowsF0N8L20 : Done (-1) 0 corner0 20 2 := ⟨by decide +kernel⟩
private theorem RowsF0N8L22 : Done (-1) 0 corner0 22 2 := ⟨by decide +kernel⟩
private theorem RowsF0N8L24 : Done (-1) 0 corner0 24 2 := ⟨by decide +kernel⟩
private theorem RowsF0N8L26 : Done (-1) 0 corner0 26 2 := ⟨by decide +kernel⟩
private theorem RowsF0N8L28 : Done (-1) 0 corner0 28 2 := ⟨by decide +kernel⟩
private theorem RowsF0N8L30 : Done (-1) 0 corner0 30 2 := ⟨by decide +kernel⟩
private theorem RowsF0N8L32 : Done (-1) 0 corner0 32 2 := ⟨by decide +kernel⟩
private theorem RowsF0N8L34 : Done (-1) 0 corner0 34 2 := ⟨by decide +kernel⟩
private theorem RowsF0N8L36 : Done (-1) 0 corner0 36 2 := ⟨by decide +kernel⟩
private theorem RowsF0N8L38 : Done (-1) 0 corner0 38 2 := ⟨by decide +kernel⟩

theorem RowsF0N8 : Done (-1) 0 corner0 8 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF0N8L8 RowsF0N8L10) (Done.join RowsF0N8L12 RowsF0N8L14)) (Done.join (Done.join RowsF0N8L16 RowsF0N8L18) (Done.join RowsF0N8L20 RowsF0N8L22))) (Done.join (Done.join (Done.join RowsF0N8L24 RowsF0N8L26) (Done.join RowsF0N8L28 RowsF0N8L30)) (Done.join (Done.join RowsF0N8L32 RowsF0N8L34) (Done.join RowsF0N8L36 RowsF0N8L38))))

#print axioms FivePairs.CornerBatches.RowsF0N8
end FivePairs.CornerBatches
