module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF4N72L72 : Done (1) 0 corner4 72 2 := ⟨by decide +kernel⟩
private theorem RowsF4N72L74 : Done (1) 0 corner4 74 2 := ⟨by decide +kernel⟩
private theorem RowsF4N72L76 : Done (1) 0 corner4 76 2 := ⟨by decide +kernel⟩
private theorem RowsF4N72L78 : Done (1) 0 corner4 78 2 := ⟨by decide +kernel⟩
private theorem RowsF4N72L80 : Done (1) 0 corner4 80 2 := ⟨by decide +kernel⟩
private theorem RowsF4N72L82 : Done (1) 0 corner4 82 2 := ⟨by decide +kernel⟩
private theorem RowsF4N72L84 : Done (1) 0 corner4 84 2 := ⟨by decide +kernel⟩
private theorem RowsF4N72L86 : Done (1) 0 corner4 86 2 := ⟨by decide +kernel⟩
private theorem RowsF4N72L88 : Done (1) 0 corner4 88 2 := ⟨by decide +kernel⟩
private theorem RowsF4N72L90 : Done (1) 0 corner4 90 2 := ⟨by decide +kernel⟩
private theorem RowsF4N72L92 : Done (1) 0 corner4 92 2 := ⟨by decide +kernel⟩
private theorem RowsF4N72L94 : Done (1) 0 corner4 94 2 := ⟨by decide +kernel⟩
private theorem RowsF4N72L96 : Done (1) 0 corner4 96 2 := ⟨by decide +kernel⟩
private theorem RowsF4N72L98 : Done (1) 0 corner4 98 2 := ⟨by decide +kernel⟩
private theorem RowsF4N72L100 : Done (1) 0 corner4 100 2 := ⟨by decide +kernel⟩
private theorem RowsF4N72L102 : Done (1) 0 corner4 102 2 := ⟨by decide +kernel⟩

theorem RowsF4N72 : Done (1) 0 corner4 72 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF4N72L72 RowsF4N72L74) (Done.join RowsF4N72L76 RowsF4N72L78)) (Done.join (Done.join RowsF4N72L80 RowsF4N72L82) (Done.join RowsF4N72L84 RowsF4N72L86))) (Done.join (Done.join (Done.join RowsF4N72L88 RowsF4N72L90) (Done.join RowsF4N72L92 RowsF4N72L94)) (Done.join (Done.join RowsF4N72L96 RowsF4N72L98) (Done.join RowsF4N72L100 RowsF4N72L102))))

#print axioms FivePairs.CornerBatches.RowsF4N72
end FivePairs.CornerBatches
