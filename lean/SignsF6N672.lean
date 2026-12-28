module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N672L672 : Done (1) corner6 672 4 := ⟨by decide +kernel⟩
private theorem SignsF6N672L676 : Done (1) corner6 676 4 := ⟨by decide +kernel⟩
private theorem SignsF6N672L680 : Done (1) corner6 680 4 := ⟨by decide +kernel⟩
private theorem SignsF6N672L684 : Done (1) corner6 684 4 := ⟨by decide +kernel⟩
private theorem SignsF6N672L688 : Done (1) corner6 688 4 := ⟨by decide +kernel⟩
private theorem SignsF6N672L692 : Done (1) corner6 692 4 := ⟨by decide +kernel⟩
private theorem SignsF6N672L696 : Done (1) corner6 696 4 := ⟨by decide +kernel⟩
private theorem SignsF6N672L700 : Done (1) corner6 700 4 := ⟨by decide +kernel⟩

theorem SignsF6N672 : Done (1) corner6 672 32 :=
  (Done.join (Done.join (Done.join SignsF6N672L672 SignsF6N672L676) (Done.join SignsF6N672L680 SignsF6N672L684)) (Done.join (Done.join SignsF6N672L688 SignsF6N672L692) (Done.join SignsF6N672L696 SignsF6N672L700)))

#print axioms FivePairs.Reachable.SignsF6N672
end FivePairs.Reachable
