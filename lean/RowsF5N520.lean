module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF5N520L520 : Done (1) 1 corner5 520 2 := ⟨by decide +kernel⟩
private theorem RowsF5N520L522 : Done (1) 1 corner5 522 2 := ⟨by decide +kernel⟩
private theorem RowsF5N520L524 : Done (1) 1 corner5 524 2 := ⟨by decide +kernel⟩
private theorem RowsF5N520L526 : Done (1) 1 corner5 526 2 := ⟨by decide +kernel⟩
private theorem RowsF5N520L528 : Done (1) 1 corner5 528 2 := ⟨by decide +kernel⟩
private theorem RowsF5N520L530 : Done (1) 1 corner5 530 2 := ⟨by decide +kernel⟩
private theorem RowsF5N520L532 : Done (1) 1 corner5 532 2 := ⟨by decide +kernel⟩
private theorem RowsF5N520L534 : Done (1) 1 corner5 534 2 := ⟨by decide +kernel⟩
private theorem RowsF5N520L536 : Done (1) 1 corner5 536 2 := ⟨by decide +kernel⟩
private theorem RowsF5N520L538 : Done (1) 1 corner5 538 2 := ⟨by decide +kernel⟩
private theorem RowsF5N520L540 : Done (1) 1 corner5 540 2 := ⟨by decide +kernel⟩
private theorem RowsF5N520L542 : Done (1) 1 corner5 542 2 := ⟨by decide +kernel⟩
private theorem RowsF5N520L544 : Done (1) 1 corner5 544 2 := ⟨by decide +kernel⟩
private theorem RowsF5N520L546 : Done (1) 1 corner5 546 2 := ⟨by decide +kernel⟩
private theorem RowsF5N520L548 : Done (1) 1 corner5 548 2 := ⟨by decide +kernel⟩
private theorem RowsF5N520L550 : Done (1) 1 corner5 550 2 := ⟨by decide +kernel⟩

theorem RowsF5N520 : Done (1) 1 corner5 520 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF5N520L520 RowsF5N520L522) (Done.join RowsF5N520L524 RowsF5N520L526)) (Done.join (Done.join RowsF5N520L528 RowsF5N520L530) (Done.join RowsF5N520L532 RowsF5N520L534))) (Done.join (Done.join (Done.join RowsF5N520L536 RowsF5N520L538) (Done.join RowsF5N520L540 RowsF5N520L542)) (Done.join (Done.join RowsF5N520L544 RowsF5N520L546) (Done.join RowsF5N520L548 RowsF5N520L550))))

#print axioms FivePairs.CornerBatches.RowsF5N520
end FivePairs.CornerBatches
