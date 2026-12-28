module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF5N456L456 : Done (1) 1 corner5 456 2 := ⟨by decide +kernel⟩
private theorem RowsF5N456L458 : Done (1) 1 corner5 458 2 := ⟨by decide +kernel⟩
private theorem RowsF5N456L460 : Done (1) 1 corner5 460 2 := ⟨by decide +kernel⟩
private theorem RowsF5N456L462 : Done (1) 1 corner5 462 2 := ⟨by decide +kernel⟩
private theorem RowsF5N456L464 : Done (1) 1 corner5 464 2 := ⟨by decide +kernel⟩
private theorem RowsF5N456L466 : Done (1) 1 corner5 466 2 := ⟨by decide +kernel⟩
private theorem RowsF5N456L468 : Done (1) 1 corner5 468 2 := ⟨by decide +kernel⟩
private theorem RowsF5N456L470 : Done (1) 1 corner5 470 2 := ⟨by decide +kernel⟩
private theorem RowsF5N456L472 : Done (1) 1 corner5 472 2 := ⟨by decide +kernel⟩
private theorem RowsF5N456L474 : Done (1) 1 corner5 474 2 := ⟨by decide +kernel⟩
private theorem RowsF5N456L476 : Done (1) 1 corner5 476 2 := ⟨by decide +kernel⟩
private theorem RowsF5N456L478 : Done (1) 1 corner5 478 2 := ⟨by decide +kernel⟩
private theorem RowsF5N456L480 : Done (1) 1 corner5 480 2 := ⟨by decide +kernel⟩
private theorem RowsF5N456L482 : Done (1) 1 corner5 482 2 := ⟨by decide +kernel⟩
private theorem RowsF5N456L484 : Done (1) 1 corner5 484 2 := ⟨by decide +kernel⟩
private theorem RowsF5N456L486 : Done (1) 1 corner5 486 2 := ⟨by decide +kernel⟩

theorem RowsF5N456 : Done (1) 1 corner5 456 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF5N456L456 RowsF5N456L458) (Done.join RowsF5N456L460 RowsF5N456L462)) (Done.join (Done.join RowsF5N456L464 RowsF5N456L466) (Done.join RowsF5N456L468 RowsF5N456L470))) (Done.join (Done.join (Done.join RowsF5N456L472 RowsF5N456L474) (Done.join RowsF5N456L476 RowsF5N456L478)) (Done.join (Done.join RowsF5N456L480 RowsF5N456L482) (Done.join RowsF5N456L484 RowsF5N456L486))))

#print axioms FivePairs.CornerBatches.RowsF5N456
end FivePairs.CornerBatches
