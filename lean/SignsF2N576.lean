module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N576L576 : Done (-1) corner2 576 4 := ⟨by decide +kernel⟩
private theorem SignsF2N576L580 : Done (-1) corner2 580 4 := ⟨by decide +kernel⟩
private theorem SignsF2N576L584 : Done (-1) corner2 584 4 := ⟨by decide +kernel⟩
private theorem SignsF2N576L588 : Done (-1) corner2 588 4 := ⟨by decide +kernel⟩
private theorem SignsF2N576L592 : Done (-1) corner2 592 4 := ⟨by decide +kernel⟩
private theorem SignsF2N576L596 : Done (-1) corner2 596 4 := ⟨by decide +kernel⟩
private theorem SignsF2N576L600 : Done (-1) corner2 600 4 := ⟨by decide +kernel⟩
private theorem SignsF2N576L604 : Done (-1) corner2 604 4 := ⟨by decide +kernel⟩

theorem SignsF2N576 : Done (-1) corner2 576 32 :=
  (Done.join (Done.join (Done.join SignsF2N576L576 SignsF2N576L580) (Done.join SignsF2N576L584 SignsF2N576L588)) (Done.join (Done.join SignsF2N576L592 SignsF2N576L596) (Done.join SignsF2N576L600 SignsF2N576L604)))

#print axioms FivePairs.Reachable.SignsF2N576
end FivePairs.Reachable
