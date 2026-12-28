module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF0N104L104 : Done (-1) 0 corner0 104 2 := ⟨by decide +kernel⟩
private theorem RowsF0N104L106 : Done (-1) 0 corner0 106 2 := ⟨by decide +kernel⟩
private theorem RowsF0N104L108 : Done (-1) 0 corner0 108 2 := ⟨by decide +kernel⟩
private theorem RowsF0N104L110 : Done (-1) 0 corner0 110 2 := ⟨by decide +kernel⟩
private theorem RowsF0N104L112 : Done (-1) 0 corner0 112 2 := ⟨by decide +kernel⟩
private theorem RowsF0N104L114 : Done (-1) 0 corner0 114 2 := ⟨by decide +kernel⟩
private theorem RowsF0N104L116 : Done (-1) 0 corner0 116 2 := ⟨by decide +kernel⟩
private theorem RowsF0N104L118 : Done (-1) 0 corner0 118 2 := ⟨by decide +kernel⟩
private theorem RowsF0N104L120 : Done (-1) 0 corner0 120 2 := ⟨by decide +kernel⟩
private theorem RowsF0N104L122 : Done (-1) 0 corner0 122 2 := ⟨by decide +kernel⟩
private theorem RowsF0N104L124 : Done (-1) 0 corner0 124 2 := ⟨by decide +kernel⟩
private theorem RowsF0N104L126 : Done (-1) 0 corner0 126 2 := ⟨by decide +kernel⟩
private theorem RowsF0N104L128 : Done (-1) 0 corner0 128 2 := ⟨by decide +kernel⟩
private theorem RowsF0N104L130 : Done (-1) 0 corner0 130 2 := ⟨by decide +kernel⟩
private theorem RowsF0N104L132 : Done (-1) 0 corner0 132 2 := ⟨by decide +kernel⟩
private theorem RowsF0N104L134 : Done (-1) 0 corner0 134 2 := ⟨by decide +kernel⟩

theorem RowsF0N104 : Done (-1) 0 corner0 104 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF0N104L104 RowsF0N104L106) (Done.join RowsF0N104L108 RowsF0N104L110)) (Done.join (Done.join RowsF0N104L112 RowsF0N104L114) (Done.join RowsF0N104L116 RowsF0N104L118))) (Done.join (Done.join (Done.join RowsF0N104L120 RowsF0N104L122) (Done.join RowsF0N104L124 RowsF0N104L126)) (Done.join (Done.join RowsF0N104L128 RowsF0N104L130) (Done.join RowsF0N104L132 RowsF0N104L134))))

#print axioms FivePairs.CornerBatches.RowsF0N104
end FivePairs.CornerBatches
