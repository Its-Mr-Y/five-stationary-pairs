module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF5N360L360 : Done (1) 1 corner5 360 2 := ⟨by decide +kernel⟩
private theorem RowsF5N360L362 : Done (1) 1 corner5 362 2 := ⟨by decide +kernel⟩
private theorem RowsF5N360L364 : Done (1) 1 corner5 364 2 := ⟨by decide +kernel⟩
private theorem RowsF5N360L366 : Done (1) 1 corner5 366 2 := ⟨by decide +kernel⟩
private theorem RowsF5N360L368 : Done (1) 1 corner5 368 2 := ⟨by decide +kernel⟩
private theorem RowsF5N360L370 : Done (1) 1 corner5 370 2 := ⟨by decide +kernel⟩
private theorem RowsF5N360L372 : Done (1) 1 corner5 372 2 := ⟨by decide +kernel⟩
private theorem RowsF5N360L374 : Done (1) 1 corner5 374 2 := ⟨by decide +kernel⟩
private theorem RowsF5N360L376 : Done (1) 1 corner5 376 2 := ⟨by decide +kernel⟩
private theorem RowsF5N360L378 : Done (1) 1 corner5 378 2 := ⟨by decide +kernel⟩
private theorem RowsF5N360L380 : Done (1) 1 corner5 380 2 := ⟨by decide +kernel⟩
private theorem RowsF5N360L382 : Done (1) 1 corner5 382 2 := ⟨by decide +kernel⟩
private theorem RowsF5N360L384 : Done (1) 1 corner5 384 2 := ⟨by decide +kernel⟩
private theorem RowsF5N360L386 : Done (1) 1 corner5 386 2 := ⟨by decide +kernel⟩
private theorem RowsF5N360L388 : Done (1) 1 corner5 388 2 := ⟨by decide +kernel⟩
private theorem RowsF5N360L390 : Done (1) 1 corner5 390 2 := ⟨by decide +kernel⟩

theorem RowsF5N360 : Done (1) 1 corner5 360 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF5N360L360 RowsF5N360L362) (Done.join RowsF5N360L364 RowsF5N360L366)) (Done.join (Done.join RowsF5N360L368 RowsF5N360L370) (Done.join RowsF5N360L372 RowsF5N360L374))) (Done.join (Done.join (Done.join RowsF5N360L376 RowsF5N360L378) (Done.join RowsF5N360L380 RowsF5N360L382)) (Done.join (Done.join RowsF5N360L384 RowsF5N360L386) (Done.join RowsF5N360L388 RowsF5N360L390))))

#print axioms FivePairs.CornerBatches.RowsF5N360
end FivePairs.CornerBatches
