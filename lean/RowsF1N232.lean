module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF1N232L232 : Done (-1) 1 corner1 232 2 := ⟨by decide +kernel⟩
private theorem RowsF1N232L234 : Done (-1) 1 corner1 234 2 := ⟨by decide +kernel⟩
private theorem RowsF1N232L236 : Done (-1) 1 corner1 236 2 := ⟨by decide +kernel⟩
private theorem RowsF1N232L238 : Done (-1) 1 corner1 238 2 := ⟨by decide +kernel⟩
private theorem RowsF1N232L240 : Done (-1) 1 corner1 240 2 := ⟨by decide +kernel⟩
private theorem RowsF1N232L242 : Done (-1) 1 corner1 242 2 := ⟨by decide +kernel⟩
private theorem RowsF1N232L244 : Done (-1) 1 corner1 244 2 := ⟨by decide +kernel⟩
private theorem RowsF1N232L246 : Done (-1) 1 corner1 246 2 := ⟨by decide +kernel⟩
private theorem RowsF1N232L248 : Done (-1) 1 corner1 248 2 := ⟨by decide +kernel⟩
private theorem RowsF1N232L250 : Done (-1) 1 corner1 250 2 := ⟨by decide +kernel⟩
private theorem RowsF1N232L252 : Done (-1) 1 corner1 252 2 := ⟨by decide +kernel⟩
private theorem RowsF1N232L254 : Done (-1) 1 corner1 254 2 := ⟨by decide +kernel⟩
private theorem RowsF1N232L256 : Done (-1) 1 corner1 256 2 := ⟨by decide +kernel⟩
private theorem RowsF1N232L258 : Done (-1) 1 corner1 258 2 := ⟨by decide +kernel⟩
private theorem RowsF1N232L260 : Done (-1) 1 corner1 260 2 := ⟨by decide +kernel⟩
private theorem RowsF1N232L262 : Done (-1) 1 corner1 262 2 := ⟨by decide +kernel⟩

theorem RowsF1N232 : Done (-1) 1 corner1 232 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF1N232L232 RowsF1N232L234) (Done.join RowsF1N232L236 RowsF1N232L238)) (Done.join (Done.join RowsF1N232L240 RowsF1N232L242) (Done.join RowsF1N232L244 RowsF1N232L246))) (Done.join (Done.join (Done.join RowsF1N232L248 RowsF1N232L250) (Done.join RowsF1N232L252 RowsF1N232L254)) (Done.join (Done.join RowsF1N232L256 RowsF1N232L258) (Done.join RowsF1N232L260 RowsF1N232L262))))

#print axioms FivePairs.CornerBatches.RowsF1N232
end FivePairs.CornerBatches
