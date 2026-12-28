module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF1N264L264 : Done (-1) 1 corner1 264 2 := ⟨by decide +kernel⟩
private theorem RowsF1N264L266 : Done (-1) 1 corner1 266 2 := ⟨by decide +kernel⟩
private theorem RowsF1N264L268 : Done (-1) 1 corner1 268 2 := ⟨by decide +kernel⟩
private theorem RowsF1N264L270 : Done (-1) 1 corner1 270 2 := ⟨by decide +kernel⟩
private theorem RowsF1N264L272 : Done (-1) 1 corner1 272 2 := ⟨by decide +kernel⟩
private theorem RowsF1N264L274 : Done (-1) 1 corner1 274 2 := ⟨by decide +kernel⟩
private theorem RowsF1N264L276 : Done (-1) 1 corner1 276 2 := ⟨by decide +kernel⟩
private theorem RowsF1N264L278 : Done (-1) 1 corner1 278 2 := ⟨by decide +kernel⟩
private theorem RowsF1N264L280 : Done (-1) 1 corner1 280 2 := ⟨by decide +kernel⟩
private theorem RowsF1N264L282 : Done (-1) 1 corner1 282 2 := ⟨by decide +kernel⟩
private theorem RowsF1N264L284 : Done (-1) 1 corner1 284 2 := ⟨by decide +kernel⟩
private theorem RowsF1N264L286 : Done (-1) 1 corner1 286 2 := ⟨by decide +kernel⟩
private theorem RowsF1N264L288 : Done (-1) 1 corner1 288 2 := ⟨by decide +kernel⟩
private theorem RowsF1N264L290 : Done (-1) 1 corner1 290 2 := ⟨by decide +kernel⟩
private theorem RowsF1N264L292 : Done (-1) 1 corner1 292 2 := ⟨by decide +kernel⟩
private theorem RowsF1N264L294 : Done (-1) 1 corner1 294 2 := ⟨by decide +kernel⟩

theorem RowsF1N264 : Done (-1) 1 corner1 264 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF1N264L264 RowsF1N264L266) (Done.join RowsF1N264L268 RowsF1N264L270)) (Done.join (Done.join RowsF1N264L272 RowsF1N264L274) (Done.join RowsF1N264L276 RowsF1N264L278))) (Done.join (Done.join (Done.join RowsF1N264L280 RowsF1N264L282) (Done.join RowsF1N264L284 RowsF1N264L286)) (Done.join (Done.join RowsF1N264L288 RowsF1N264L290) (Done.join RowsF1N264L292 RowsF1N264L294))))

#print axioms FivePairs.CornerBatches.RowsF1N264
end FivePairs.CornerBatches
