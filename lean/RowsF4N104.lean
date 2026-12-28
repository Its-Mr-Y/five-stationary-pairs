module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF4N104L104 : Done (1) 0 corner4 104 2 := ⟨by decide +kernel⟩
private theorem RowsF4N104L106 : Done (1) 0 corner4 106 2 := ⟨by decide +kernel⟩
private theorem RowsF4N104L108 : Done (1) 0 corner4 108 2 := ⟨by decide +kernel⟩
private theorem RowsF4N104L110 : Done (1) 0 corner4 110 2 := ⟨by decide +kernel⟩
private theorem RowsF4N104L112 : Done (1) 0 corner4 112 2 := ⟨by decide +kernel⟩
private theorem RowsF4N104L114 : Done (1) 0 corner4 114 2 := ⟨by decide +kernel⟩
private theorem RowsF4N104L116 : Done (1) 0 corner4 116 2 := ⟨by decide +kernel⟩
private theorem RowsF4N104L118 : Done (1) 0 corner4 118 2 := ⟨by decide +kernel⟩
private theorem RowsF4N104L120 : Done (1) 0 corner4 120 2 := ⟨by decide +kernel⟩
private theorem RowsF4N104L122 : Done (1) 0 corner4 122 2 := ⟨by decide +kernel⟩
private theorem RowsF4N104L124 : Done (1) 0 corner4 124 2 := ⟨by decide +kernel⟩
private theorem RowsF4N104L126 : Done (1) 0 corner4 126 2 := ⟨by decide +kernel⟩
private theorem RowsF4N104L128 : Done (1) 0 corner4 128 2 := ⟨by decide +kernel⟩
private theorem RowsF4N104L130 : Done (1) 0 corner4 130 2 := ⟨by decide +kernel⟩
private theorem RowsF4N104L132 : Done (1) 0 corner4 132 2 := ⟨by decide +kernel⟩
private theorem RowsF4N104L134 : Done (1) 0 corner4 134 2 := ⟨by decide +kernel⟩

theorem RowsF4N104 : Done (1) 0 corner4 104 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF4N104L104 RowsF4N104L106) (Done.join RowsF4N104L108 RowsF4N104L110)) (Done.join (Done.join RowsF4N104L112 RowsF4N104L114) (Done.join RowsF4N104L116 RowsF4N104L118))) (Done.join (Done.join (Done.join RowsF4N104L120 RowsF4N104L122) (Done.join RowsF4N104L124 RowsF4N104L126)) (Done.join (Done.join RowsF4N104L128 RowsF4N104L130) (Done.join RowsF4N104L132 RowsF4N104L134))))

#print axioms FivePairs.CornerBatches.RowsF4N104
end FivePairs.CornerBatches
