module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF0N72L72 : Done (-1) 0 corner0 72 2 := ⟨by decide +kernel⟩
private theorem RowsF0N72L74 : Done (-1) 0 corner0 74 2 := ⟨by decide +kernel⟩
private theorem RowsF0N72L76 : Done (-1) 0 corner0 76 2 := ⟨by decide +kernel⟩
private theorem RowsF0N72L78 : Done (-1) 0 corner0 78 2 := ⟨by decide +kernel⟩
private theorem RowsF0N72L80 : Done (-1) 0 corner0 80 2 := ⟨by decide +kernel⟩
private theorem RowsF0N72L82 : Done (-1) 0 corner0 82 2 := ⟨by decide +kernel⟩
private theorem RowsF0N72L84 : Done (-1) 0 corner0 84 2 := ⟨by decide +kernel⟩
private theorem RowsF0N72L86 : Done (-1) 0 corner0 86 2 := ⟨by decide +kernel⟩
private theorem RowsF0N72L88 : Done (-1) 0 corner0 88 2 := ⟨by decide +kernel⟩
private theorem RowsF0N72L90 : Done (-1) 0 corner0 90 2 := ⟨by decide +kernel⟩
private theorem RowsF0N72L92 : Done (-1) 0 corner0 92 2 := ⟨by decide +kernel⟩
private theorem RowsF0N72L94 : Done (-1) 0 corner0 94 2 := ⟨by decide +kernel⟩
private theorem RowsF0N72L96 : Done (-1) 0 corner0 96 2 := ⟨by decide +kernel⟩
private theorem RowsF0N72L98 : Done (-1) 0 corner0 98 2 := ⟨by decide +kernel⟩
private theorem RowsF0N72L100 : Done (-1) 0 corner0 100 2 := ⟨by decide +kernel⟩
private theorem RowsF0N72L102 : Done (-1) 0 corner0 102 2 := ⟨by decide +kernel⟩

theorem RowsF0N72 : Done (-1) 0 corner0 72 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF0N72L72 RowsF0N72L74) (Done.join RowsF0N72L76 RowsF0N72L78)) (Done.join (Done.join RowsF0N72L80 RowsF0N72L82) (Done.join RowsF0N72L84 RowsF0N72L86))) (Done.join (Done.join (Done.join RowsF0N72L88 RowsF0N72L90) (Done.join RowsF0N72L92 RowsF0N72L94)) (Done.join (Done.join RowsF0N72L96 RowsF0N72L98) (Done.join RowsF0N72L100 RowsF0N72L102))))

#print axioms FivePairs.CornerBatches.RowsF0N72
end FivePairs.CornerBatches
