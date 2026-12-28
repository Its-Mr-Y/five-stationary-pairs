module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF5N232L232 : Done (1) 1 corner5 232 2 := ⟨by decide +kernel⟩
private theorem RowsF5N232L234 : Done (1) 1 corner5 234 2 := ⟨by decide +kernel⟩
private theorem RowsF5N232L236 : Done (1) 1 corner5 236 2 := ⟨by decide +kernel⟩
private theorem RowsF5N232L238 : Done (1) 1 corner5 238 2 := ⟨by decide +kernel⟩
private theorem RowsF5N232L240 : Done (1) 1 corner5 240 2 := ⟨by decide +kernel⟩
private theorem RowsF5N232L242 : Done (1) 1 corner5 242 2 := ⟨by decide +kernel⟩
private theorem RowsF5N232L244 : Done (1) 1 corner5 244 2 := ⟨by decide +kernel⟩
private theorem RowsF5N232L246 : Done (1) 1 corner5 246 2 := ⟨by decide +kernel⟩
private theorem RowsF5N232L248 : Done (1) 1 corner5 248 2 := ⟨by decide +kernel⟩
private theorem RowsF5N232L250 : Done (1) 1 corner5 250 2 := ⟨by decide +kernel⟩
private theorem RowsF5N232L252 : Done (1) 1 corner5 252 2 := ⟨by decide +kernel⟩
private theorem RowsF5N232L254 : Done (1) 1 corner5 254 2 := ⟨by decide +kernel⟩
private theorem RowsF5N232L256 : Done (1) 1 corner5 256 2 := ⟨by decide +kernel⟩
private theorem RowsF5N232L258 : Done (1) 1 corner5 258 2 := ⟨by decide +kernel⟩
private theorem RowsF5N232L260 : Done (1) 1 corner5 260 2 := ⟨by decide +kernel⟩
private theorem RowsF5N232L262 : Done (1) 1 corner5 262 2 := ⟨by decide +kernel⟩

theorem RowsF5N232 : Done (1) 1 corner5 232 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF5N232L232 RowsF5N232L234) (Done.join RowsF5N232L236 RowsF5N232L238)) (Done.join (Done.join RowsF5N232L240 RowsF5N232L242) (Done.join RowsF5N232L244 RowsF5N232L246))) (Done.join (Done.join (Done.join RowsF5N232L248 RowsF5N232L250) (Done.join RowsF5N232L252 RowsF5N232L254)) (Done.join (Done.join RowsF5N232L256 RowsF5N232L258) (Done.join RowsF5N232L260 RowsF5N232L262))))

#print axioms FivePairs.CornerBatches.RowsF5N232
end FivePairs.CornerBatches
