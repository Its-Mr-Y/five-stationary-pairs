module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF1N136L136 : Done (-1) 1 corner1 136 2 := ⟨by decide +kernel⟩
private theorem RowsF1N136L138 : Done (-1) 1 corner1 138 2 := ⟨by decide +kernel⟩
private theorem RowsF1N136L140 : Done (-1) 1 corner1 140 2 := ⟨by decide +kernel⟩
private theorem RowsF1N136L142 : Done (-1) 1 corner1 142 2 := ⟨by decide +kernel⟩
private theorem RowsF1N136L144 : Done (-1) 1 corner1 144 2 := ⟨by decide +kernel⟩
private theorem RowsF1N136L146 : Done (-1) 1 corner1 146 2 := ⟨by decide +kernel⟩
private theorem RowsF1N136L148 : Done (-1) 1 corner1 148 2 := ⟨by decide +kernel⟩
private theorem RowsF1N136L150 : Done (-1) 1 corner1 150 2 := ⟨by decide +kernel⟩
private theorem RowsF1N136L152 : Done (-1) 1 corner1 152 2 := ⟨by decide +kernel⟩
private theorem RowsF1N136L154 : Done (-1) 1 corner1 154 2 := ⟨by decide +kernel⟩
private theorem RowsF1N136L156 : Done (-1) 1 corner1 156 2 := ⟨by decide +kernel⟩
private theorem RowsF1N136L158 : Done (-1) 1 corner1 158 2 := ⟨by decide +kernel⟩
private theorem RowsF1N136L160 : Done (-1) 1 corner1 160 2 := ⟨by decide +kernel⟩
private theorem RowsF1N136L162 : Done (-1) 1 corner1 162 2 := ⟨by decide +kernel⟩
private theorem RowsF1N136L164 : Done (-1) 1 corner1 164 2 := ⟨by decide +kernel⟩
private theorem RowsF1N136L166 : Done (-1) 1 corner1 166 2 := ⟨by decide +kernel⟩

theorem RowsF1N136 : Done (-1) 1 corner1 136 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF1N136L136 RowsF1N136L138) (Done.join RowsF1N136L140 RowsF1N136L142)) (Done.join (Done.join RowsF1N136L144 RowsF1N136L146) (Done.join RowsF1N136L148 RowsF1N136L150))) (Done.join (Done.join (Done.join RowsF1N136L152 RowsF1N136L154) (Done.join RowsF1N136L156 RowsF1N136L158)) (Done.join (Done.join RowsF1N136L160 RowsF1N136L162) (Done.join RowsF1N136L164 RowsF1N136L166))))

#print axioms FivePairs.CornerBatches.RowsF1N136
end FivePairs.CornerBatches
