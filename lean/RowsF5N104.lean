module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF5N104L104 : Done (1) 1 corner5 104 2 := ⟨by decide +kernel⟩
private theorem RowsF5N104L106 : Done (1) 1 corner5 106 2 := ⟨by decide +kernel⟩
private theorem RowsF5N104L108 : Done (1) 1 corner5 108 2 := ⟨by decide +kernel⟩
private theorem RowsF5N104L110 : Done (1) 1 corner5 110 2 := ⟨by decide +kernel⟩
private theorem RowsF5N104L112 : Done (1) 1 corner5 112 2 := ⟨by decide +kernel⟩
private theorem RowsF5N104L114 : Done (1) 1 corner5 114 2 := ⟨by decide +kernel⟩
private theorem RowsF5N104L116 : Done (1) 1 corner5 116 2 := ⟨by decide +kernel⟩
private theorem RowsF5N104L118 : Done (1) 1 corner5 118 2 := ⟨by decide +kernel⟩
private theorem RowsF5N104L120 : Done (1) 1 corner5 120 2 := ⟨by decide +kernel⟩
private theorem RowsF5N104L122 : Done (1) 1 corner5 122 2 := ⟨by decide +kernel⟩
private theorem RowsF5N104L124 : Done (1) 1 corner5 124 2 := ⟨by decide +kernel⟩
private theorem RowsF5N104L126 : Done (1) 1 corner5 126 2 := ⟨by decide +kernel⟩
private theorem RowsF5N104L128 : Done (1) 1 corner5 128 2 := ⟨by decide +kernel⟩
private theorem RowsF5N104L130 : Done (1) 1 corner5 130 2 := ⟨by decide +kernel⟩
private theorem RowsF5N104L132 : Done (1) 1 corner5 132 2 := ⟨by decide +kernel⟩
private theorem RowsF5N104L134 : Done (1) 1 corner5 134 2 := ⟨by decide +kernel⟩

theorem RowsF5N104 : Done (1) 1 corner5 104 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF5N104L104 RowsF5N104L106) (Done.join RowsF5N104L108 RowsF5N104L110)) (Done.join (Done.join RowsF5N104L112 RowsF5N104L114) (Done.join RowsF5N104L116 RowsF5N104L118))) (Done.join (Done.join (Done.join RowsF5N104L120 RowsF5N104L122) (Done.join RowsF5N104L124 RowsF5N104L126)) (Done.join (Done.join RowsF5N104L128 RowsF5N104L130) (Done.join RowsF5N104L132 RowsF5N104L134))))

#print axioms FivePairs.CornerBatches.RowsF5N104
end FivePairs.CornerBatches
