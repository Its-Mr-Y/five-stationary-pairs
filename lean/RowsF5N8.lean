module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF5N8L8 : Done (1) 1 corner5 8 2 := ⟨by decide +kernel⟩
private theorem RowsF5N8L10 : Done (1) 1 corner5 10 2 := ⟨by decide +kernel⟩
private theorem RowsF5N8L12 : Done (1) 1 corner5 12 2 := ⟨by decide +kernel⟩
private theorem RowsF5N8L14 : Done (1) 1 corner5 14 2 := ⟨by decide +kernel⟩
private theorem RowsF5N8L16 : Done (1) 1 corner5 16 2 := ⟨by decide +kernel⟩
private theorem RowsF5N8L18 : Done (1) 1 corner5 18 2 := ⟨by decide +kernel⟩
private theorem RowsF5N8L20 : Done (1) 1 corner5 20 2 := ⟨by decide +kernel⟩
private theorem RowsF5N8L22 : Done (1) 1 corner5 22 2 := ⟨by decide +kernel⟩
private theorem RowsF5N8L24 : Done (1) 1 corner5 24 2 := ⟨by decide +kernel⟩
private theorem RowsF5N8L26 : Done (1) 1 corner5 26 2 := ⟨by decide +kernel⟩
private theorem RowsF5N8L28 : Done (1) 1 corner5 28 2 := ⟨by decide +kernel⟩
private theorem RowsF5N8L30 : Done (1) 1 corner5 30 2 := ⟨by decide +kernel⟩
private theorem RowsF5N8L32 : Done (1) 1 corner5 32 2 := ⟨by decide +kernel⟩
private theorem RowsF5N8L34 : Done (1) 1 corner5 34 2 := ⟨by decide +kernel⟩
private theorem RowsF5N8L36 : Done (1) 1 corner5 36 2 := ⟨by decide +kernel⟩
private theorem RowsF5N8L38 : Done (1) 1 corner5 38 2 := ⟨by decide +kernel⟩

theorem RowsF5N8 : Done (1) 1 corner5 8 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF5N8L8 RowsF5N8L10) (Done.join RowsF5N8L12 RowsF5N8L14)) (Done.join (Done.join RowsF5N8L16 RowsF5N8L18) (Done.join RowsF5N8L20 RowsF5N8L22))) (Done.join (Done.join (Done.join RowsF5N8L24 RowsF5N8L26) (Done.join RowsF5N8L28 RowsF5N8L30)) (Done.join (Done.join RowsF5N8L32 RowsF5N8L34) (Done.join RowsF5N8L36 RowsF5N8L38))))

#print axioms FivePairs.CornerBatches.RowsF5N8
end FivePairs.CornerBatches
