module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF5N392L392 : Done (1) 1 corner5 392 2 := ⟨by decide +kernel⟩
private theorem RowsF5N392L394 : Done (1) 1 corner5 394 2 := ⟨by decide +kernel⟩
private theorem RowsF5N392L396 : Done (1) 1 corner5 396 2 := ⟨by decide +kernel⟩
private theorem RowsF5N392L398 : Done (1) 1 corner5 398 2 := ⟨by decide +kernel⟩
private theorem RowsF5N392L400 : Done (1) 1 corner5 400 2 := ⟨by decide +kernel⟩
private theorem RowsF5N392L402 : Done (1) 1 corner5 402 2 := ⟨by decide +kernel⟩
private theorem RowsF5N392L404 : Done (1) 1 corner5 404 2 := ⟨by decide +kernel⟩
private theorem RowsF5N392L406 : Done (1) 1 corner5 406 2 := ⟨by decide +kernel⟩
private theorem RowsF5N392L408 : Done (1) 1 corner5 408 2 := ⟨by decide +kernel⟩
private theorem RowsF5N392L410 : Done (1) 1 corner5 410 2 := ⟨by decide +kernel⟩
private theorem RowsF5N392L412 : Done (1) 1 corner5 412 2 := ⟨by decide +kernel⟩
private theorem RowsF5N392L414 : Done (1) 1 corner5 414 2 := ⟨by decide +kernel⟩
private theorem RowsF5N392L416 : Done (1) 1 corner5 416 2 := ⟨by decide +kernel⟩
private theorem RowsF5N392L418 : Done (1) 1 corner5 418 2 := ⟨by decide +kernel⟩
private theorem RowsF5N392L420 : Done (1) 1 corner5 420 2 := ⟨by decide +kernel⟩
private theorem RowsF5N392L422 : Done (1) 1 corner5 422 2 := ⟨by decide +kernel⟩

theorem RowsF5N392 : Done (1) 1 corner5 392 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF5N392L392 RowsF5N392L394) (Done.join RowsF5N392L396 RowsF5N392L398)) (Done.join (Done.join RowsF5N392L400 RowsF5N392L402) (Done.join RowsF5N392L404 RowsF5N392L406))) (Done.join (Done.join (Done.join RowsF5N392L408 RowsF5N392L410) (Done.join RowsF5N392L412 RowsF5N392L414)) (Done.join (Done.join RowsF5N392L416 RowsF5N392L418) (Done.join RowsF5N392L420 RowsF5N392L422))))

#print axioms FivePairs.CornerBatches.RowsF5N392
end FivePairs.CornerBatches
