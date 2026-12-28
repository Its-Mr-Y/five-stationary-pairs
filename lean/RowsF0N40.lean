module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF0N40L40 : Done (-1) 0 corner0 40 2 := ⟨by decide +kernel⟩
private theorem RowsF0N40L42 : Done (-1) 0 corner0 42 2 := ⟨by decide +kernel⟩
private theorem RowsF0N40L44 : Done (-1) 0 corner0 44 2 := ⟨by decide +kernel⟩
private theorem RowsF0N40L46 : Done (-1) 0 corner0 46 2 := ⟨by decide +kernel⟩
private theorem RowsF0N40L48 : Done (-1) 0 corner0 48 2 := ⟨by decide +kernel⟩
private theorem RowsF0N40L50 : Done (-1) 0 corner0 50 2 := ⟨by decide +kernel⟩
private theorem RowsF0N40L52 : Done (-1) 0 corner0 52 2 := ⟨by decide +kernel⟩
private theorem RowsF0N40L54 : Done (-1) 0 corner0 54 2 := ⟨by decide +kernel⟩
private theorem RowsF0N40L56 : Done (-1) 0 corner0 56 2 := ⟨by decide +kernel⟩
private theorem RowsF0N40L58 : Done (-1) 0 corner0 58 2 := ⟨by decide +kernel⟩
private theorem RowsF0N40L60 : Done (-1) 0 corner0 60 2 := ⟨by decide +kernel⟩
private theorem RowsF0N40L62 : Done (-1) 0 corner0 62 2 := ⟨by decide +kernel⟩
private theorem RowsF0N40L64 : Done (-1) 0 corner0 64 2 := ⟨by decide +kernel⟩
private theorem RowsF0N40L66 : Done (-1) 0 corner0 66 2 := ⟨by decide +kernel⟩
private theorem RowsF0N40L68 : Done (-1) 0 corner0 68 2 := ⟨by decide +kernel⟩
private theorem RowsF0N40L70 : Done (-1) 0 corner0 70 2 := ⟨by decide +kernel⟩

theorem RowsF0N40 : Done (-1) 0 corner0 40 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF0N40L40 RowsF0N40L42) (Done.join RowsF0N40L44 RowsF0N40L46)) (Done.join (Done.join RowsF0N40L48 RowsF0N40L50) (Done.join RowsF0N40L52 RowsF0N40L54))) (Done.join (Done.join (Done.join RowsF0N40L56 RowsF0N40L58) (Done.join RowsF0N40L60 RowsF0N40L62)) (Done.join (Done.join RowsF0N40L64 RowsF0N40L66) (Done.join RowsF0N40L68 RowsF0N40L70))))

#print axioms FivePairs.CornerBatches.RowsF0N40
end FivePairs.CornerBatches
