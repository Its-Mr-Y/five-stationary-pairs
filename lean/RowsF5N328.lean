module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF5N328L328 : Done (1) 1 corner5 328 2 := ⟨by decide +kernel⟩
private theorem RowsF5N328L330 : Done (1) 1 corner5 330 2 := ⟨by decide +kernel⟩
private theorem RowsF5N328L332 : Done (1) 1 corner5 332 2 := ⟨by decide +kernel⟩
private theorem RowsF5N328L334 : Done (1) 1 corner5 334 2 := ⟨by decide +kernel⟩
private theorem RowsF5N328L336 : Done (1) 1 corner5 336 2 := ⟨by decide +kernel⟩
private theorem RowsF5N328L338 : Done (1) 1 corner5 338 2 := ⟨by decide +kernel⟩
private theorem RowsF5N328L340 : Done (1) 1 corner5 340 2 := ⟨by decide +kernel⟩
private theorem RowsF5N328L342 : Done (1) 1 corner5 342 2 := ⟨by decide +kernel⟩
private theorem RowsF5N328L344 : Done (1) 1 corner5 344 2 := ⟨by decide +kernel⟩
private theorem RowsF5N328L346 : Done (1) 1 corner5 346 2 := ⟨by decide +kernel⟩
private theorem RowsF5N328L348 : Done (1) 1 corner5 348 2 := ⟨by decide +kernel⟩
private theorem RowsF5N328L350 : Done (1) 1 corner5 350 2 := ⟨by decide +kernel⟩
private theorem RowsF5N328L352 : Done (1) 1 corner5 352 2 := ⟨by decide +kernel⟩
private theorem RowsF5N328L354 : Done (1) 1 corner5 354 2 := ⟨by decide +kernel⟩
private theorem RowsF5N328L356 : Done (1) 1 corner5 356 2 := ⟨by decide +kernel⟩
private theorem RowsF5N328L358 : Done (1) 1 corner5 358 2 := ⟨by decide +kernel⟩

theorem RowsF5N328 : Done (1) 1 corner5 328 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF5N328L328 RowsF5N328L330) (Done.join RowsF5N328L332 RowsF5N328L334)) (Done.join (Done.join RowsF5N328L336 RowsF5N328L338) (Done.join RowsF5N328L340 RowsF5N328L342))) (Done.join (Done.join (Done.join RowsF5N328L344 RowsF5N328L346) (Done.join RowsF5N328L348 RowsF5N328L350)) (Done.join (Done.join RowsF5N328L352 RowsF5N328L354) (Done.join RowsF5N328L356 RowsF5N328L358))))

#print axioms FivePairs.CornerBatches.RowsF5N328
end FivePairs.CornerBatches
