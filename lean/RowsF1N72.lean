module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF1N72L72 : Done (-1) 1 corner1 72 2 := ⟨by decide +kernel⟩
private theorem RowsF1N72L74 : Done (-1) 1 corner1 74 2 := ⟨by decide +kernel⟩
private theorem RowsF1N72L76 : Done (-1) 1 corner1 76 2 := ⟨by decide +kernel⟩
private theorem RowsF1N72L78 : Done (-1) 1 corner1 78 2 := ⟨by decide +kernel⟩
private theorem RowsF1N72L80 : Done (-1) 1 corner1 80 2 := ⟨by decide +kernel⟩
private theorem RowsF1N72L82 : Done (-1) 1 corner1 82 2 := ⟨by decide +kernel⟩
private theorem RowsF1N72L84 : Done (-1) 1 corner1 84 2 := ⟨by decide +kernel⟩
private theorem RowsF1N72L86 : Done (-1) 1 corner1 86 2 := ⟨by decide +kernel⟩
private theorem RowsF1N72L88 : Done (-1) 1 corner1 88 2 := ⟨by decide +kernel⟩
private theorem RowsF1N72L90 : Done (-1) 1 corner1 90 2 := ⟨by decide +kernel⟩
private theorem RowsF1N72L92 : Done (-1) 1 corner1 92 2 := ⟨by decide +kernel⟩
private theorem RowsF1N72L94 : Done (-1) 1 corner1 94 2 := ⟨by decide +kernel⟩
private theorem RowsF1N72L96 : Done (-1) 1 corner1 96 2 := ⟨by decide +kernel⟩
private theorem RowsF1N72L98 : Done (-1) 1 corner1 98 2 := ⟨by decide +kernel⟩
private theorem RowsF1N72L100 : Done (-1) 1 corner1 100 2 := ⟨by decide +kernel⟩
private theorem RowsF1N72L102 : Done (-1) 1 corner1 102 2 := ⟨by decide +kernel⟩

theorem RowsF1N72 : Done (-1) 1 corner1 72 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF1N72L72 RowsF1N72L74) (Done.join RowsF1N72L76 RowsF1N72L78)) (Done.join (Done.join RowsF1N72L80 RowsF1N72L82) (Done.join RowsF1N72L84 RowsF1N72L86))) (Done.join (Done.join (Done.join RowsF1N72L88 RowsF1N72L90) (Done.join RowsF1N72L92 RowsF1N72L94)) (Done.join (Done.join RowsF1N72L96 RowsF1N72L98) (Done.join RowsF1N72L100 RowsF1N72L102))))

#print axioms FivePairs.CornerBatches.RowsF1N72
end FivePairs.CornerBatches
