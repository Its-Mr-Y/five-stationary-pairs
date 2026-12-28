module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N544L544 : Done (-1) corner2 544 4 := ⟨by decide +kernel⟩
private theorem SignsF2N544L548 : Done (-1) corner2 548 4 := ⟨by decide +kernel⟩
private theorem SignsF2N544L552 : Done (-1) corner2 552 4 := ⟨by decide +kernel⟩
private theorem SignsF2N544L556 : Done (-1) corner2 556 4 := ⟨by decide +kernel⟩
private theorem SignsF2N544L560 : Done (-1) corner2 560 4 := ⟨by decide +kernel⟩
private theorem SignsF2N544L564 : Done (-1) corner2 564 4 := ⟨by decide +kernel⟩
private theorem SignsF2N544L568 : Done (-1) corner2 568 4 := ⟨by decide +kernel⟩
private theorem SignsF2N544L572 : Done (-1) corner2 572 4 := ⟨by decide +kernel⟩

theorem SignsF2N544 : Done (-1) corner2 544 32 :=
  (Done.join (Done.join (Done.join SignsF2N544L544 SignsF2N544L548) (Done.join SignsF2N544L552 SignsF2N544L556)) (Done.join (Done.join SignsF2N544L560 SignsF2N544L564) (Done.join SignsF2N544L568 SignsF2N544L572)))

#print axioms FivePairs.Reachable.SignsF2N544
end FivePairs.Reachable
