module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF5N72L72 : Done (1) 1 corner5 72 2 := ⟨by decide +kernel⟩
private theorem RowsF5N72L74 : Done (1) 1 corner5 74 2 := ⟨by decide +kernel⟩
private theorem RowsF5N72L76 : Done (1) 1 corner5 76 2 := ⟨by decide +kernel⟩
private theorem RowsF5N72L78 : Done (1) 1 corner5 78 2 := ⟨by decide +kernel⟩
private theorem RowsF5N72L80 : Done (1) 1 corner5 80 2 := ⟨by decide +kernel⟩
private theorem RowsF5N72L82 : Done (1) 1 corner5 82 2 := ⟨by decide +kernel⟩
private theorem RowsF5N72L84 : Done (1) 1 corner5 84 2 := ⟨by decide +kernel⟩
private theorem RowsF5N72L86 : Done (1) 1 corner5 86 2 := ⟨by decide +kernel⟩
private theorem RowsF5N72L88 : Done (1) 1 corner5 88 2 := ⟨by decide +kernel⟩
private theorem RowsF5N72L90 : Done (1) 1 corner5 90 2 := ⟨by decide +kernel⟩
private theorem RowsF5N72L92 : Done (1) 1 corner5 92 2 := ⟨by decide +kernel⟩
private theorem RowsF5N72L94 : Done (1) 1 corner5 94 2 := ⟨by decide +kernel⟩
private theorem RowsF5N72L96 : Done (1) 1 corner5 96 2 := ⟨by decide +kernel⟩
private theorem RowsF5N72L98 : Done (1) 1 corner5 98 2 := ⟨by decide +kernel⟩
private theorem RowsF5N72L100 : Done (1) 1 corner5 100 2 := ⟨by decide +kernel⟩
private theorem RowsF5N72L102 : Done (1) 1 corner5 102 2 := ⟨by decide +kernel⟩

theorem RowsF5N72 : Done (1) 1 corner5 72 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF5N72L72 RowsF5N72L74) (Done.join RowsF5N72L76 RowsF5N72L78)) (Done.join (Done.join RowsF5N72L80 RowsF5N72L82) (Done.join RowsF5N72L84 RowsF5N72L86))) (Done.join (Done.join (Done.join RowsF5N72L88 RowsF5N72L90) (Done.join RowsF5N72L92 RowsF5N72L94)) (Done.join (Done.join RowsF5N72L96 RowsF5N72L98) (Done.join RowsF5N72L100 RowsF5N72L102))))

#print axioms FivePairs.CornerBatches.RowsF5N72
end FivePairs.CornerBatches
