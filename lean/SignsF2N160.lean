module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N160L160 : Done (-1) corner2 160 4 := ⟨by decide +kernel⟩
private theorem SignsF2N160L164 : Done (-1) corner2 164 4 := ⟨by decide +kernel⟩
private theorem SignsF2N160L168 : Done (-1) corner2 168 4 := ⟨by decide +kernel⟩
private theorem SignsF2N160L172 : Done (-1) corner2 172 4 := ⟨by decide +kernel⟩
private theorem SignsF2N160L176 : Done (-1) corner2 176 4 := ⟨by decide +kernel⟩
private theorem SignsF2N160L180 : Done (-1) corner2 180 4 := ⟨by decide +kernel⟩
private theorem SignsF2N160L184 : Done (-1) corner2 184 4 := ⟨by decide +kernel⟩
private theorem SignsF2N160L188 : Done (-1) corner2 188 4 := ⟨by decide +kernel⟩

theorem SignsF2N160 : Done (-1) corner2 160 32 :=
  (Done.join (Done.join (Done.join SignsF2N160L160 SignsF2N160L164) (Done.join SignsF2N160L168 SignsF2N160L172)) (Done.join (Done.join SignsF2N160L176 SignsF2N160L180) (Done.join SignsF2N160L184 SignsF2N160L188)))

#print axioms FivePairs.Reachable.SignsF2N160
end FivePairs.Reachable
