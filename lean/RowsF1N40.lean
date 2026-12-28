module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF1N40L40 : Done (-1) 1 corner1 40 2 := ⟨by decide +kernel⟩
private theorem RowsF1N40L42 : Done (-1) 1 corner1 42 2 := ⟨by decide +kernel⟩
private theorem RowsF1N40L44 : Done (-1) 1 corner1 44 2 := ⟨by decide +kernel⟩
private theorem RowsF1N40L46 : Done (-1) 1 corner1 46 2 := ⟨by decide +kernel⟩
private theorem RowsF1N40L48 : Done (-1) 1 corner1 48 2 := ⟨by decide +kernel⟩
private theorem RowsF1N40L50 : Done (-1) 1 corner1 50 2 := ⟨by decide +kernel⟩
private theorem RowsF1N40L52 : Done (-1) 1 corner1 52 2 := ⟨by decide +kernel⟩
private theorem RowsF1N40L54 : Done (-1) 1 corner1 54 2 := ⟨by decide +kernel⟩
private theorem RowsF1N40L56 : Done (-1) 1 corner1 56 2 := ⟨by decide +kernel⟩
private theorem RowsF1N40L58 : Done (-1) 1 corner1 58 2 := ⟨by decide +kernel⟩
private theorem RowsF1N40L60 : Done (-1) 1 corner1 60 2 := ⟨by decide +kernel⟩
private theorem RowsF1N40L62 : Done (-1) 1 corner1 62 2 := ⟨by decide +kernel⟩
private theorem RowsF1N40L64 : Done (-1) 1 corner1 64 2 := ⟨by decide +kernel⟩
private theorem RowsF1N40L66 : Done (-1) 1 corner1 66 2 := ⟨by decide +kernel⟩
private theorem RowsF1N40L68 : Done (-1) 1 corner1 68 2 := ⟨by decide +kernel⟩
private theorem RowsF1N40L70 : Done (-1) 1 corner1 70 2 := ⟨by decide +kernel⟩

theorem RowsF1N40 : Done (-1) 1 corner1 40 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF1N40L40 RowsF1N40L42) (Done.join RowsF1N40L44 RowsF1N40L46)) (Done.join (Done.join RowsF1N40L48 RowsF1N40L50) (Done.join RowsF1N40L52 RowsF1N40L54))) (Done.join (Done.join (Done.join RowsF1N40L56 RowsF1N40L58) (Done.join RowsF1N40L60 RowsF1N40L62)) (Done.join (Done.join RowsF1N40L64 RowsF1N40L66) (Done.join RowsF1N40L68 RowsF1N40L70))))

#print axioms FivePairs.CornerBatches.RowsF1N40
end FivePairs.CornerBatches
