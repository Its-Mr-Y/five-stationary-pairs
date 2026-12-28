module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N128L128 : Done (-1) corner2 128 4 := ⟨by decide +kernel⟩
private theorem SignsF2N128L132 : Done (-1) corner2 132 4 := ⟨by decide +kernel⟩
private theorem SignsF2N128L136 : Done (-1) corner2 136 4 := ⟨by decide +kernel⟩
private theorem SignsF2N128L140 : Done (-1) corner2 140 4 := ⟨by decide +kernel⟩
private theorem SignsF2N128L144 : Done (-1) corner2 144 4 := ⟨by decide +kernel⟩
private theorem SignsF2N128L148 : Done (-1) corner2 148 4 := ⟨by decide +kernel⟩
private theorem SignsF2N128L152 : Done (-1) corner2 152 4 := ⟨by decide +kernel⟩
private theorem SignsF2N128L156 : Done (-1) corner2 156 4 := ⟨by decide +kernel⟩

theorem SignsF2N128 : Done (-1) corner2 128 32 :=
  (Done.join (Done.join (Done.join SignsF2N128L128 SignsF2N128L132) (Done.join SignsF2N128L136 SignsF2N128L140)) (Done.join (Done.join SignsF2N128L144 SignsF2N128L148) (Done.join SignsF2N128L152 SignsF2N128L156)))

#print axioms FivePairs.Reachable.SignsF2N128
end FivePairs.Reachable
