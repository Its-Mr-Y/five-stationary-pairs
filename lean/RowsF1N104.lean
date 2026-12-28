module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF1N104L104 : Done (-1) 1 corner1 104 2 := ⟨by decide +kernel⟩
private theorem RowsF1N104L106 : Done (-1) 1 corner1 106 2 := ⟨by decide +kernel⟩
private theorem RowsF1N104L108 : Done (-1) 1 corner1 108 2 := ⟨by decide +kernel⟩
private theorem RowsF1N104L110 : Done (-1) 1 corner1 110 2 := ⟨by decide +kernel⟩
private theorem RowsF1N104L112 : Done (-1) 1 corner1 112 2 := ⟨by decide +kernel⟩
private theorem RowsF1N104L114 : Done (-1) 1 corner1 114 2 := ⟨by decide +kernel⟩
private theorem RowsF1N104L116 : Done (-1) 1 corner1 116 2 := ⟨by decide +kernel⟩
private theorem RowsF1N104L118 : Done (-1) 1 corner1 118 2 := ⟨by decide +kernel⟩
private theorem RowsF1N104L120 : Done (-1) 1 corner1 120 2 := ⟨by decide +kernel⟩
private theorem RowsF1N104L122 : Done (-1) 1 corner1 122 2 := ⟨by decide +kernel⟩
private theorem RowsF1N104L124 : Done (-1) 1 corner1 124 2 := ⟨by decide +kernel⟩
private theorem RowsF1N104L126 : Done (-1) 1 corner1 126 2 := ⟨by decide +kernel⟩
private theorem RowsF1N104L128 : Done (-1) 1 corner1 128 2 := ⟨by decide +kernel⟩
private theorem RowsF1N104L130 : Done (-1) 1 corner1 130 2 := ⟨by decide +kernel⟩
private theorem RowsF1N104L132 : Done (-1) 1 corner1 132 2 := ⟨by decide +kernel⟩
private theorem RowsF1N104L134 : Done (-1) 1 corner1 134 2 := ⟨by decide +kernel⟩

theorem RowsF1N104 : Done (-1) 1 corner1 104 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF1N104L104 RowsF1N104L106) (Done.join RowsF1N104L108 RowsF1N104L110)) (Done.join (Done.join RowsF1N104L112 RowsF1N104L114) (Done.join RowsF1N104L116 RowsF1N104L118))) (Done.join (Done.join (Done.join RowsF1N104L120 RowsF1N104L122) (Done.join RowsF1N104L124 RowsF1N104L126)) (Done.join (Done.join RowsF1N104L128 RowsF1N104L130) (Done.join RowsF1N104L132 RowsF1N104L134))))

#print axioms FivePairs.CornerBatches.RowsF1N104
end FivePairs.CornerBatches
