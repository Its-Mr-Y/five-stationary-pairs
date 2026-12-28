module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N544L544 : Done (1) corner6 544 4 := ⟨by decide +kernel⟩
private theorem SignsF6N544L548 : Done (1) corner6 548 4 := ⟨by decide +kernel⟩
private theorem SignsF6N544L552 : Done (1) corner6 552 4 := ⟨by decide +kernel⟩
private theorem SignsF6N544L556 : Done (1) corner6 556 4 := ⟨by decide +kernel⟩
private theorem SignsF6N544L560 : Done (1) corner6 560 4 := ⟨by decide +kernel⟩
private theorem SignsF6N544L564 : Done (1) corner6 564 4 := ⟨by decide +kernel⟩
private theorem SignsF6N544L568 : Done (1) corner6 568 4 := ⟨by decide +kernel⟩
private theorem SignsF6N544L572 : Done (1) corner6 572 4 := ⟨by decide +kernel⟩

theorem SignsF6N544 : Done (1) corner6 544 32 :=
  (Done.join (Done.join (Done.join SignsF6N544L544 SignsF6N544L548) (Done.join SignsF6N544L552 SignsF6N544L556)) (Done.join (Done.join SignsF6N544L560 SignsF6N544L564) (Done.join SignsF6N544L568 SignsF6N544L572)))

#print axioms FivePairs.Reachable.SignsF6N544
end FivePairs.Reachable
