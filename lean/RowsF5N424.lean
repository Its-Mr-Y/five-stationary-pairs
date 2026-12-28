module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF5N424L424 : Done (1) 1 corner5 424 2 := ⟨by decide +kernel⟩
private theorem RowsF5N424L426 : Done (1) 1 corner5 426 2 := ⟨by decide +kernel⟩
private theorem RowsF5N424L428 : Done (1) 1 corner5 428 2 := ⟨by decide +kernel⟩
private theorem RowsF5N424L430 : Done (1) 1 corner5 430 2 := ⟨by decide +kernel⟩
private theorem RowsF5N424L432 : Done (1) 1 corner5 432 2 := ⟨by decide +kernel⟩
private theorem RowsF5N424L434 : Done (1) 1 corner5 434 2 := ⟨by decide +kernel⟩
private theorem RowsF5N424L436 : Done (1) 1 corner5 436 2 := ⟨by decide +kernel⟩
private theorem RowsF5N424L438 : Done (1) 1 corner5 438 2 := ⟨by decide +kernel⟩
private theorem RowsF5N424L440 : Done (1) 1 corner5 440 2 := ⟨by decide +kernel⟩
private theorem RowsF5N424L442 : Done (1) 1 corner5 442 2 := ⟨by decide +kernel⟩
private theorem RowsF5N424L444 : Done (1) 1 corner5 444 2 := ⟨by decide +kernel⟩
private theorem RowsF5N424L446 : Done (1) 1 corner5 446 2 := ⟨by decide +kernel⟩
private theorem RowsF5N424L448 : Done (1) 1 corner5 448 2 := ⟨by decide +kernel⟩
private theorem RowsF5N424L450 : Done (1) 1 corner5 450 2 := ⟨by decide +kernel⟩
private theorem RowsF5N424L452 : Done (1) 1 corner5 452 2 := ⟨by decide +kernel⟩
private theorem RowsF5N424L454 : Done (1) 1 corner5 454 2 := ⟨by decide +kernel⟩

theorem RowsF5N424 : Done (1) 1 corner5 424 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF5N424L424 RowsF5N424L426) (Done.join RowsF5N424L428 RowsF5N424L430)) (Done.join (Done.join RowsF5N424L432 RowsF5N424L434) (Done.join RowsF5N424L436 RowsF5N424L438))) (Done.join (Done.join (Done.join RowsF5N424L440 RowsF5N424L442) (Done.join RowsF5N424L444 RowsF5N424L446)) (Done.join (Done.join RowsF5N424L448 RowsF5N424L450) (Done.join RowsF5N424L452 RowsF5N424L454))))

#print axioms FivePairs.CornerBatches.RowsF5N424
end FivePairs.CornerBatches
