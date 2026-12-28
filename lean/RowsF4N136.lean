module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF4N136L136 : Done (1) 0 corner4 136 2 := ⟨by decide +kernel⟩
private theorem RowsF4N136L138 : Done (1) 0 corner4 138 2 := ⟨by decide +kernel⟩
private theorem RowsF4N136L140 : Done (1) 0 corner4 140 2 := ⟨by decide +kernel⟩
private theorem RowsF4N136L142 : Done (1) 0 corner4 142 2 := ⟨by decide +kernel⟩
private theorem RowsF4N136L144 : Done (1) 0 corner4 144 2 := ⟨by decide +kernel⟩
private theorem RowsF4N136L146 : Done (1) 0 corner4 146 2 := ⟨by decide +kernel⟩
private theorem RowsF4N136L148 : Done (1) 0 corner4 148 2 := ⟨by decide +kernel⟩
private theorem RowsF4N136L150 : Done (1) 0 corner4 150 2 := ⟨by decide +kernel⟩
private theorem RowsF4N136L152 : Done (1) 0 corner4 152 2 := ⟨by decide +kernel⟩
private theorem RowsF4N136L154 : Done (1) 0 corner4 154 2 := ⟨by decide +kernel⟩
private theorem RowsF4N136L156 : Done (1) 0 corner4 156 2 := ⟨by decide +kernel⟩
private theorem RowsF4N136L158 : Done (1) 0 corner4 158 2 := ⟨by decide +kernel⟩
private theorem RowsF4N136L160 : Done (1) 0 corner4 160 2 := ⟨by decide +kernel⟩
private theorem RowsF4N136L162 : Done (1) 0 corner4 162 2 := ⟨by decide +kernel⟩
private theorem RowsF4N136L164 : Done (1) 0 corner4 164 2 := ⟨by decide +kernel⟩
private theorem RowsF4N136L166 : Done (1) 0 corner4 166 1 := ⟨by decide +kernel⟩

theorem RowsF4N136 : Done (1) 0 corner4 136 31 :=
  (Done.join (Done.join (Done.join (Done.join RowsF4N136L136 RowsF4N136L138) (Done.join RowsF4N136L140 RowsF4N136L142)) (Done.join (Done.join RowsF4N136L144 RowsF4N136L146) (Done.join RowsF4N136L148 RowsF4N136L150))) (Done.join (Done.join (Done.join RowsF4N136L152 RowsF4N136L154) (Done.join RowsF4N136L156 RowsF4N136L158)) (Done.join (Done.join RowsF4N136L160 RowsF4N136L162) (Done.join RowsF4N136L164 RowsF4N136L166))))

#print axioms FivePairs.CornerBatches.RowsF4N136
end FivePairs.CornerBatches
