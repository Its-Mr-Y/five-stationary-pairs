module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N672L672 : Done (-1) corner2 672 4 := ⟨by decide +kernel⟩
private theorem SignsF2N672L676 : Done (-1) corner2 676 4 := ⟨by decide +kernel⟩
private theorem SignsF2N672L680 : Done (-1) corner2 680 4 := ⟨by decide +kernel⟩
private theorem SignsF2N672L684 : Done (-1) corner2 684 4 := ⟨by decide +kernel⟩
private theorem SignsF2N672L688 : Done (-1) corner2 688 4 := ⟨by decide +kernel⟩
private theorem SignsF2N672L692 : Done (-1) corner2 692 4 := ⟨by decide +kernel⟩
private theorem SignsF2N672L696 : Done (-1) corner2 696 4 := ⟨by decide +kernel⟩
private theorem SignsF2N672L700 : Done (-1) corner2 700 4 := ⟨by decide +kernel⟩

theorem SignsF2N672 : Done (-1) corner2 672 32 :=
  (Done.join (Done.join (Done.join SignsF2N672L672 SignsF2N672L676) (Done.join SignsF2N672L680 SignsF2N672L684)) (Done.join (Done.join SignsF2N672L688 SignsF2N672L692) (Done.join SignsF2N672L696 SignsF2N672L700)))

#print axioms FivePairs.Reachable.SignsF2N672
end FivePairs.Reachable
