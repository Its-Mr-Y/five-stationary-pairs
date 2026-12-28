module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N128L128 : Done (1) corner6 128 4 := ⟨by decide +kernel⟩
private theorem SignsF6N128L132 : Done (1) corner6 132 4 := ⟨by decide +kernel⟩
private theorem SignsF6N128L136 : Done (1) corner6 136 4 := ⟨by decide +kernel⟩
private theorem SignsF6N128L140 : Done (1) corner6 140 4 := ⟨by decide +kernel⟩
private theorem SignsF6N128L144 : Done (1) corner6 144 4 := ⟨by decide +kernel⟩
private theorem SignsF6N128L148 : Done (1) corner6 148 4 := ⟨by decide +kernel⟩
private theorem SignsF6N128L152 : Done (1) corner6 152 4 := ⟨by decide +kernel⟩
private theorem SignsF6N128L156 : Done (1) corner6 156 4 := ⟨by decide +kernel⟩

theorem SignsF6N128 : Done (1) corner6 128 32 :=
  (Done.join (Done.join (Done.join SignsF6N128L128 SignsF6N128L132) (Done.join SignsF6N128L136 SignsF6N128L140)) (Done.join (Done.join SignsF6N128L144 SignsF6N128L148) (Done.join SignsF6N128L152 SignsF6N128L156)))

#print axioms FivePairs.Reachable.SignsF6N128
end FivePairs.Reachable
