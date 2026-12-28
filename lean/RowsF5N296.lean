module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF5N296L296 : Done (1) 1 corner5 296 2 := ⟨by decide +kernel⟩
private theorem RowsF5N296L298 : Done (1) 1 corner5 298 2 := ⟨by decide +kernel⟩
private theorem RowsF5N296L300 : Done (1) 1 corner5 300 2 := ⟨by decide +kernel⟩
private theorem RowsF5N296L302 : Done (1) 1 corner5 302 2 := ⟨by decide +kernel⟩
private theorem RowsF5N296L304 : Done (1) 1 corner5 304 2 := ⟨by decide +kernel⟩
private theorem RowsF5N296L306 : Done (1) 1 corner5 306 2 := ⟨by decide +kernel⟩
private theorem RowsF5N296L308 : Done (1) 1 corner5 308 2 := ⟨by decide +kernel⟩
private theorem RowsF5N296L310 : Done (1) 1 corner5 310 2 := ⟨by decide +kernel⟩
private theorem RowsF5N296L312 : Done (1) 1 corner5 312 2 := ⟨by decide +kernel⟩
private theorem RowsF5N296L314 : Done (1) 1 corner5 314 2 := ⟨by decide +kernel⟩
private theorem RowsF5N296L316 : Done (1) 1 corner5 316 2 := ⟨by decide +kernel⟩
private theorem RowsF5N296L318 : Done (1) 1 corner5 318 2 := ⟨by decide +kernel⟩
private theorem RowsF5N296L320 : Done (1) 1 corner5 320 2 := ⟨by decide +kernel⟩
private theorem RowsF5N296L322 : Done (1) 1 corner5 322 2 := ⟨by decide +kernel⟩
private theorem RowsF5N296L324 : Done (1) 1 corner5 324 2 := ⟨by decide +kernel⟩
private theorem RowsF5N296L326 : Done (1) 1 corner5 326 2 := ⟨by decide +kernel⟩

theorem RowsF5N296 : Done (1) 1 corner5 296 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF5N296L296 RowsF5N296L298) (Done.join RowsF5N296L300 RowsF5N296L302)) (Done.join (Done.join RowsF5N296L304 RowsF5N296L306) (Done.join RowsF5N296L308 RowsF5N296L310))) (Done.join (Done.join (Done.join RowsF5N296L312 RowsF5N296L314) (Done.join RowsF5N296L316 RowsF5N296L318)) (Done.join (Done.join RowsF5N296L320 RowsF5N296L322) (Done.join RowsF5N296L324 RowsF5N296L326))))

#print axioms FivePairs.CornerBatches.RowsF5N296
end FivePairs.CornerBatches
