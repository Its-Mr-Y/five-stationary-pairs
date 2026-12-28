module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF5N552L552 : Done (1) 1 corner5 552 2 := ⟨by decide +kernel⟩
private theorem RowsF5N552L554 : Done (1) 1 corner5 554 2 := ⟨by decide +kernel⟩
private theorem RowsF5N552L556 : Done (1) 1 corner5 556 2 := ⟨by decide +kernel⟩
private theorem RowsF5N552L558 : Done (1) 1 corner5 558 2 := ⟨by decide +kernel⟩
private theorem RowsF5N552L560 : Done (1) 1 corner5 560 2 := ⟨by decide +kernel⟩
private theorem RowsF5N552L562 : Done (1) 1 corner5 562 2 := ⟨by decide +kernel⟩
private theorem RowsF5N552L564 : Done (1) 1 corner5 564 2 := ⟨by decide +kernel⟩
private theorem RowsF5N552L566 : Done (1) 1 corner5 566 2 := ⟨by decide +kernel⟩
private theorem RowsF5N552L568 : Done (1) 1 corner5 568 2 := ⟨by decide +kernel⟩
private theorem RowsF5N552L570 : Done (1) 1 corner5 570 2 := ⟨by decide +kernel⟩
private theorem RowsF5N552L572 : Done (1) 1 corner5 572 2 := ⟨by decide +kernel⟩

theorem RowsF5N552 : Done (1) 1 corner5 552 22 :=
  (Done.join (Done.join (Done.join RowsF5N552L552 RowsF5N552L554) (Done.join RowsF5N552L556 (Done.join RowsF5N552L558 RowsF5N552L560))) (Done.join (Done.join RowsF5N552L562 (Done.join RowsF5N552L564 RowsF5N552L566)) (Done.join RowsF5N552L568 (Done.join RowsF5N552L570 RowsF5N552L572))))

#print axioms FivePairs.CornerBatches.RowsF5N552
end FivePairs.CornerBatches
