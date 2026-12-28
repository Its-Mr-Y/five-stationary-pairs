module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF5N264L264 : Done (1) 1 corner5 264 2 := ⟨by decide +kernel⟩
private theorem RowsF5N264L266 : Done (1) 1 corner5 266 2 := ⟨by decide +kernel⟩
private theorem RowsF5N264L268 : Done (1) 1 corner5 268 2 := ⟨by decide +kernel⟩
private theorem RowsF5N264L270 : Done (1) 1 corner5 270 2 := ⟨by decide +kernel⟩
private theorem RowsF5N264L272 : Done (1) 1 corner5 272 2 := ⟨by decide +kernel⟩
private theorem RowsF5N264L274 : Done (1) 1 corner5 274 2 := ⟨by decide +kernel⟩
private theorem RowsF5N264L276 : Done (1) 1 corner5 276 2 := ⟨by decide +kernel⟩
private theorem RowsF5N264L278 : Done (1) 1 corner5 278 2 := ⟨by decide +kernel⟩
private theorem RowsF5N264L280 : Done (1) 1 corner5 280 2 := ⟨by decide +kernel⟩
private theorem RowsF5N264L282 : Done (1) 1 corner5 282 2 := ⟨by decide +kernel⟩
private theorem RowsF5N264L284 : Done (1) 1 corner5 284 2 := ⟨by decide +kernel⟩
private theorem RowsF5N264L286 : Done (1) 1 corner5 286 2 := ⟨by decide +kernel⟩
private theorem RowsF5N264L288 : Done (1) 1 corner5 288 2 := ⟨by decide +kernel⟩
private theorem RowsF5N264L290 : Done (1) 1 corner5 290 2 := ⟨by decide +kernel⟩
private theorem RowsF5N264L292 : Done (1) 1 corner5 292 2 := ⟨by decide +kernel⟩
private theorem RowsF5N264L294 : Done (1) 1 corner5 294 2 := ⟨by decide +kernel⟩

theorem RowsF5N264 : Done (1) 1 corner5 264 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF5N264L264 RowsF5N264L266) (Done.join RowsF5N264L268 RowsF5N264L270)) (Done.join (Done.join RowsF5N264L272 RowsF5N264L274) (Done.join RowsF5N264L276 RowsF5N264L278))) (Done.join (Done.join (Done.join RowsF5N264L280 RowsF5N264L282) (Done.join RowsF5N264L284 RowsF5N264L286)) (Done.join (Done.join RowsF5N264L288 RowsF5N264L290) (Done.join RowsF5N264L292 RowsF5N264L294))))

#print axioms FivePairs.CornerBatches.RowsF5N264
end FivePairs.CornerBatches
