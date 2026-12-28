module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N576L576 : Done (1) corner6 576 4 := ⟨by decide +kernel⟩
private theorem SignsF6N576L580 : Done (1) corner6 580 4 := ⟨by decide +kernel⟩
private theorem SignsF6N576L584 : Done (1) corner6 584 4 := ⟨by decide +kernel⟩
private theorem SignsF6N576L588 : Done (1) corner6 588 4 := ⟨by decide +kernel⟩
private theorem SignsF6N576L592 : Done (1) corner6 592 4 := ⟨by decide +kernel⟩
private theorem SignsF6N576L596 : Done (1) corner6 596 4 := ⟨by decide +kernel⟩
private theorem SignsF6N576L600 : Done (1) corner6 600 4 := ⟨by decide +kernel⟩
private theorem SignsF6N576L604 : Done (1) corner6 604 4 := ⟨by decide +kernel⟩

theorem SignsF6N576 : Done (1) corner6 576 32 :=
  (Done.join (Done.join (Done.join SignsF6N576L576 SignsF6N576L580) (Done.join SignsF6N576L584 SignsF6N576L588)) (Done.join (Done.join SignsF6N576L592 SignsF6N576L596) (Done.join SignsF6N576L600 SignsF6N576L604)))

#print axioms FivePairs.Reachable.SignsF6N576
end FivePairs.Reachable
