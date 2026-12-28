module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF5N40L40 : Done (1) 1 corner5 40 2 := ⟨by decide +kernel⟩
private theorem RowsF5N40L42 : Done (1) 1 corner5 42 2 := ⟨by decide +kernel⟩
private theorem RowsF5N40L44 : Done (1) 1 corner5 44 2 := ⟨by decide +kernel⟩
private theorem RowsF5N40L46 : Done (1) 1 corner5 46 2 := ⟨by decide +kernel⟩
private theorem RowsF5N40L48 : Done (1) 1 corner5 48 2 := ⟨by decide +kernel⟩
private theorem RowsF5N40L50 : Done (1) 1 corner5 50 2 := ⟨by decide +kernel⟩
private theorem RowsF5N40L52 : Done (1) 1 corner5 52 2 := ⟨by decide +kernel⟩
private theorem RowsF5N40L54 : Done (1) 1 corner5 54 2 := ⟨by decide +kernel⟩
private theorem RowsF5N40L56 : Done (1) 1 corner5 56 2 := ⟨by decide +kernel⟩
private theorem RowsF5N40L58 : Done (1) 1 corner5 58 2 := ⟨by decide +kernel⟩
private theorem RowsF5N40L60 : Done (1) 1 corner5 60 2 := ⟨by decide +kernel⟩
private theorem RowsF5N40L62 : Done (1) 1 corner5 62 2 := ⟨by decide +kernel⟩
private theorem RowsF5N40L64 : Done (1) 1 corner5 64 2 := ⟨by decide +kernel⟩
private theorem RowsF5N40L66 : Done (1) 1 corner5 66 2 := ⟨by decide +kernel⟩
private theorem RowsF5N40L68 : Done (1) 1 corner5 68 2 := ⟨by decide +kernel⟩
private theorem RowsF5N40L70 : Done (1) 1 corner5 70 2 := ⟨by decide +kernel⟩

theorem RowsF5N40 : Done (1) 1 corner5 40 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF5N40L40 RowsF5N40L42) (Done.join RowsF5N40L44 RowsF5N40L46)) (Done.join (Done.join RowsF5N40L48 RowsF5N40L50) (Done.join RowsF5N40L52 RowsF5N40L54))) (Done.join (Done.join (Done.join RowsF5N40L56 RowsF5N40L58) (Done.join RowsF5N40L60 RowsF5N40L62)) (Done.join (Done.join RowsF5N40L64 RowsF5N40L66) (Done.join RowsF5N40L68 RowsF5N40L70))))

#print axioms FivePairs.CornerBatches.RowsF5N40
end FivePairs.CornerBatches
