module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF4N8L8 : Done (1) 0 corner4 8 2 := ⟨by decide +kernel⟩
private theorem RowsF4N8L10 : Done (1) 0 corner4 10 2 := ⟨by decide +kernel⟩
private theorem RowsF4N8L12 : Done (1) 0 corner4 12 2 := ⟨by decide +kernel⟩
private theorem RowsF4N8L14 : Done (1) 0 corner4 14 2 := ⟨by decide +kernel⟩
private theorem RowsF4N8L16 : Done (1) 0 corner4 16 2 := ⟨by decide +kernel⟩
private theorem RowsF4N8L18 : Done (1) 0 corner4 18 2 := ⟨by decide +kernel⟩
private theorem RowsF4N8L20 : Done (1) 0 corner4 20 2 := ⟨by decide +kernel⟩
private theorem RowsF4N8L22 : Done (1) 0 corner4 22 2 := ⟨by decide +kernel⟩
private theorem RowsF4N8L24 : Done (1) 0 corner4 24 2 := ⟨by decide +kernel⟩
private theorem RowsF4N8L26 : Done (1) 0 corner4 26 2 := ⟨by decide +kernel⟩
private theorem RowsF4N8L28 : Done (1) 0 corner4 28 2 := ⟨by decide +kernel⟩
private theorem RowsF4N8L30 : Done (1) 0 corner4 30 2 := ⟨by decide +kernel⟩
private theorem RowsF4N8L32 : Done (1) 0 corner4 32 2 := ⟨by decide +kernel⟩
private theorem RowsF4N8L34 : Done (1) 0 corner4 34 2 := ⟨by decide +kernel⟩
private theorem RowsF4N8L36 : Done (1) 0 corner4 36 2 := ⟨by decide +kernel⟩
private theorem RowsF4N8L38 : Done (1) 0 corner4 38 2 := ⟨by decide +kernel⟩

theorem RowsF4N8 : Done (1) 0 corner4 8 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF4N8L8 RowsF4N8L10) (Done.join RowsF4N8L12 RowsF4N8L14)) (Done.join (Done.join RowsF4N8L16 RowsF4N8L18) (Done.join RowsF4N8L20 RowsF4N8L22))) (Done.join (Done.join (Done.join RowsF4N8L24 RowsF4N8L26) (Done.join RowsF4N8L28 RowsF4N8L30)) (Done.join (Done.join RowsF4N8L32 RowsF4N8L34) (Done.join RowsF4N8L36 RowsF4N8L38))))

#print axioms FivePairs.CornerBatches.RowsF4N8
end FivePairs.CornerBatches
