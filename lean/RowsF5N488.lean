module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF5N488L488 : Done (1) 1 corner5 488 2 := ⟨by decide +kernel⟩
private theorem RowsF5N488L490 : Done (1) 1 corner5 490 2 := ⟨by decide +kernel⟩
private theorem RowsF5N488L492 : Done (1) 1 corner5 492 2 := ⟨by decide +kernel⟩
private theorem RowsF5N488L494 : Done (1) 1 corner5 494 2 := ⟨by decide +kernel⟩
private theorem RowsF5N488L496 : Done (1) 1 corner5 496 2 := ⟨by decide +kernel⟩
private theorem RowsF5N488L498 : Done (1) 1 corner5 498 2 := ⟨by decide +kernel⟩
private theorem RowsF5N488L500 : Done (1) 1 corner5 500 2 := ⟨by decide +kernel⟩
private theorem RowsF5N488L502 : Done (1) 1 corner5 502 2 := ⟨by decide +kernel⟩
private theorem RowsF5N488L504 : Done (1) 1 corner5 504 2 := ⟨by decide +kernel⟩
private theorem RowsF5N488L506 : Done (1) 1 corner5 506 2 := ⟨by decide +kernel⟩
private theorem RowsF5N488L508 : Done (1) 1 corner5 508 2 := ⟨by decide +kernel⟩
private theorem RowsF5N488L510 : Done (1) 1 corner5 510 2 := ⟨by decide +kernel⟩
private theorem RowsF5N488L512 : Done (1) 1 corner5 512 2 := ⟨by decide +kernel⟩
private theorem RowsF5N488L514 : Done (1) 1 corner5 514 2 := ⟨by decide +kernel⟩
private theorem RowsF5N488L516 : Done (1) 1 corner5 516 2 := ⟨by decide +kernel⟩
private theorem RowsF5N488L518 : Done (1) 1 corner5 518 2 := ⟨by decide +kernel⟩

theorem RowsF5N488 : Done (1) 1 corner5 488 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF5N488L488 RowsF5N488L490) (Done.join RowsF5N488L492 RowsF5N488L494)) (Done.join (Done.join RowsF5N488L496 RowsF5N488L498) (Done.join RowsF5N488L500 RowsF5N488L502))) (Done.join (Done.join (Done.join RowsF5N488L504 RowsF5N488L506) (Done.join RowsF5N488L508 RowsF5N488L510)) (Done.join (Done.join RowsF5N488L512 RowsF5N488L514) (Done.join RowsF5N488L516 RowsF5N488L518))))

#print axioms FivePairs.CornerBatches.RowsF5N488
end FivePairs.CornerBatches
