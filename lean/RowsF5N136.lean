module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF5N136L136 : Done (1) 1 corner5 136 2 := ⟨by decide +kernel⟩
private theorem RowsF5N136L138 : Done (1) 1 corner5 138 2 := ⟨by decide +kernel⟩
private theorem RowsF5N136L140 : Done (1) 1 corner5 140 2 := ⟨by decide +kernel⟩
private theorem RowsF5N136L142 : Done (1) 1 corner5 142 2 := ⟨by decide +kernel⟩
private theorem RowsF5N136L144 : Done (1) 1 corner5 144 2 := ⟨by decide +kernel⟩
private theorem RowsF5N136L146 : Done (1) 1 corner5 146 2 := ⟨by decide +kernel⟩
private theorem RowsF5N136L148 : Done (1) 1 corner5 148 2 := ⟨by decide +kernel⟩
private theorem RowsF5N136L150 : Done (1) 1 corner5 150 2 := ⟨by decide +kernel⟩
private theorem RowsF5N136L152 : Done (1) 1 corner5 152 2 := ⟨by decide +kernel⟩
private theorem RowsF5N136L154 : Done (1) 1 corner5 154 2 := ⟨by decide +kernel⟩
private theorem RowsF5N136L156 : Done (1) 1 corner5 156 2 := ⟨by decide +kernel⟩
private theorem RowsF5N136L158 : Done (1) 1 corner5 158 2 := ⟨by decide +kernel⟩
private theorem RowsF5N136L160 : Done (1) 1 corner5 160 2 := ⟨by decide +kernel⟩
private theorem RowsF5N136L162 : Done (1) 1 corner5 162 2 := ⟨by decide +kernel⟩
private theorem RowsF5N136L164 : Done (1) 1 corner5 164 2 := ⟨by decide +kernel⟩
private theorem RowsF5N136L166 : Done (1) 1 corner5 166 2 := ⟨by decide +kernel⟩

theorem RowsF5N136 : Done (1) 1 corner5 136 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF5N136L136 RowsF5N136L138) (Done.join RowsF5N136L140 RowsF5N136L142)) (Done.join (Done.join RowsF5N136L144 RowsF5N136L146) (Done.join RowsF5N136L148 RowsF5N136L150))) (Done.join (Done.join (Done.join RowsF5N136L152 RowsF5N136L154) (Done.join RowsF5N136L156 RowsF5N136L158)) (Done.join (Done.join RowsF5N136L160 RowsF5N136L162) (Done.join RowsF5N136L164 RowsF5N136L166))))

#print axioms FivePairs.CornerBatches.RowsF5N136
end FivePairs.CornerBatches
