module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF4N40L40 : Done (1) 0 corner4 40 2 := ⟨by decide +kernel⟩
private theorem RowsF4N40L42 : Done (1) 0 corner4 42 2 := ⟨by decide +kernel⟩
private theorem RowsF4N40L44 : Done (1) 0 corner4 44 2 := ⟨by decide +kernel⟩
private theorem RowsF4N40L46 : Done (1) 0 corner4 46 2 := ⟨by decide +kernel⟩
private theorem RowsF4N40L48 : Done (1) 0 corner4 48 2 := ⟨by decide +kernel⟩
private theorem RowsF4N40L50 : Done (1) 0 corner4 50 2 := ⟨by decide +kernel⟩
private theorem RowsF4N40L52 : Done (1) 0 corner4 52 2 := ⟨by decide +kernel⟩
private theorem RowsF4N40L54 : Done (1) 0 corner4 54 2 := ⟨by decide +kernel⟩
private theorem RowsF4N40L56 : Done (1) 0 corner4 56 2 := ⟨by decide +kernel⟩
private theorem RowsF4N40L58 : Done (1) 0 corner4 58 2 := ⟨by decide +kernel⟩
private theorem RowsF4N40L60 : Done (1) 0 corner4 60 2 := ⟨by decide +kernel⟩
private theorem RowsF4N40L62 : Done (1) 0 corner4 62 2 := ⟨by decide +kernel⟩
private theorem RowsF4N40L64 : Done (1) 0 corner4 64 2 := ⟨by decide +kernel⟩
private theorem RowsF4N40L66 : Done (1) 0 corner4 66 2 := ⟨by decide +kernel⟩
private theorem RowsF4N40L68 : Done (1) 0 corner4 68 2 := ⟨by decide +kernel⟩
private theorem RowsF4N40L70 : Done (1) 0 corner4 70 2 := ⟨by decide +kernel⟩

theorem RowsF4N40 : Done (1) 0 corner4 40 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF4N40L40 RowsF4N40L42) (Done.join RowsF4N40L44 RowsF4N40L46)) (Done.join (Done.join RowsF4N40L48 RowsF4N40L50) (Done.join RowsF4N40L52 RowsF4N40L54))) (Done.join (Done.join (Done.join RowsF4N40L56 RowsF4N40L58) (Done.join RowsF4N40L60 RowsF4N40L62)) (Done.join (Done.join RowsF4N40L64 RowsF4N40L66) (Done.join RowsF4N40L68 RowsF4N40L70))))

#print axioms FivePairs.CornerBatches.RowsF4N40
end FivePairs.CornerBatches
