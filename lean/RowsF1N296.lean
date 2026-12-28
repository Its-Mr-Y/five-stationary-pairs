module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF1N296L296 : Done (-1) 1 corner1 296 2 := ⟨by decide +kernel⟩
private theorem RowsF1N296L298 : Done (-1) 1 corner1 298 2 := ⟨by decide +kernel⟩
private theorem RowsF1N296L300 : Done (-1) 1 corner1 300 2 := ⟨by decide +kernel⟩
private theorem RowsF1N296L302 : Done (-1) 1 corner1 302 2 := ⟨by decide +kernel⟩
private theorem RowsF1N296L304 : Done (-1) 1 corner1 304 2 := ⟨by decide +kernel⟩
private theorem RowsF1N296L306 : Done (-1) 1 corner1 306 2 := ⟨by decide +kernel⟩
private theorem RowsF1N296L308 : Done (-1) 1 corner1 308 2 := ⟨by decide +kernel⟩
private theorem RowsF1N296L310 : Done (-1) 1 corner1 310 2 := ⟨by decide +kernel⟩

theorem RowsF1N296 : Done (-1) 1 corner1 296 16 :=
  (Done.join (Done.join (Done.join RowsF1N296L296 RowsF1N296L298) (Done.join RowsF1N296L300 RowsF1N296L302)) (Done.join (Done.join RowsF1N296L304 RowsF1N296L306) (Done.join RowsF1N296L308 RowsF1N296L310)))

#print axioms FivePairs.CornerBatches.RowsF1N296
end FivePairs.CornerBatches
