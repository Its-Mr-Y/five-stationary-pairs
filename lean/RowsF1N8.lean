module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF1N8L8 : Done (-1) 1 corner1 8 2 := ⟨by decide +kernel⟩
private theorem RowsF1N8L10 : Done (-1) 1 corner1 10 2 := ⟨by decide +kernel⟩
private theorem RowsF1N8L12 : Done (-1) 1 corner1 12 2 := ⟨by decide +kernel⟩
private theorem RowsF1N8L14 : Done (-1) 1 corner1 14 2 := ⟨by decide +kernel⟩
private theorem RowsF1N8L16 : Done (-1) 1 corner1 16 2 := ⟨by decide +kernel⟩
private theorem RowsF1N8L18 : Done (-1) 1 corner1 18 2 := ⟨by decide +kernel⟩
private theorem RowsF1N8L20 : Done (-1) 1 corner1 20 2 := ⟨by decide +kernel⟩
private theorem RowsF1N8L22 : Done (-1) 1 corner1 22 2 := ⟨by decide +kernel⟩
private theorem RowsF1N8L24 : Done (-1) 1 corner1 24 2 := ⟨by decide +kernel⟩
private theorem RowsF1N8L26 : Done (-1) 1 corner1 26 2 := ⟨by decide +kernel⟩
private theorem RowsF1N8L28 : Done (-1) 1 corner1 28 2 := ⟨by decide +kernel⟩
private theorem RowsF1N8L30 : Done (-1) 1 corner1 30 2 := ⟨by decide +kernel⟩
private theorem RowsF1N8L32 : Done (-1) 1 corner1 32 2 := ⟨by decide +kernel⟩
private theorem RowsF1N8L34 : Done (-1) 1 corner1 34 2 := ⟨by decide +kernel⟩
private theorem RowsF1N8L36 : Done (-1) 1 corner1 36 2 := ⟨by decide +kernel⟩
private theorem RowsF1N8L38 : Done (-1) 1 corner1 38 2 := ⟨by decide +kernel⟩

theorem RowsF1N8 : Done (-1) 1 corner1 8 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF1N8L8 RowsF1N8L10) (Done.join RowsF1N8L12 RowsF1N8L14)) (Done.join (Done.join RowsF1N8L16 RowsF1N8L18) (Done.join RowsF1N8L20 RowsF1N8L22))) (Done.join (Done.join (Done.join RowsF1N8L24 RowsF1N8L26) (Done.join RowsF1N8L28 RowsF1N8L30)) (Done.join (Done.join RowsF1N8L32 RowsF1N8L34) (Done.join RowsF1N8L36 RowsF1N8L38))))

#print axioms FivePairs.CornerBatches.RowsF1N8
end FivePairs.CornerBatches
