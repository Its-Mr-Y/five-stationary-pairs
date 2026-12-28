module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N832L832 : Done (-1) corner2 832 4 := ⟨by decide +kernel⟩
private theorem SignsF2N832L836 : Done (-1) corner2 836 4 := ⟨by decide +kernel⟩
private theorem SignsF2N832L840 : Done (-1) corner2 840 4 := ⟨by decide +kernel⟩
private theorem SignsF2N832L844 : Done (-1) corner2 844 4 := ⟨by decide +kernel⟩
private theorem SignsF2N832L848 : Done (-1) corner2 848 4 := ⟨by decide +kernel⟩
private theorem SignsF2N832L852 : Done (-1) corner2 852 4 := ⟨by decide +kernel⟩
private theorem SignsF2N832L856 : Done (-1) corner2 856 4 := ⟨by decide +kernel⟩
private theorem SignsF2N832L860 : Done (-1) corner2 860 4 := ⟨by decide +kernel⟩

theorem SignsF2N832 : Done (-1) corner2 832 32 :=
  (Done.join (Done.join (Done.join SignsF2N832L832 SignsF2N832L836) (Done.join SignsF2N832L840 SignsF2N832L844)) (Done.join (Done.join SignsF2N832L848 SignsF2N832L852) (Done.join SignsF2N832L856 SignsF2N832L860)))

#print axioms FivePairs.Reachable.SignsF2N832
end FivePairs.Reachable
