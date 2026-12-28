module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N224L224 : Done (-1) corner2 224 4 := ⟨by decide +kernel⟩
private theorem SignsF2N224L228 : Done (-1) corner2 228 4 := ⟨by decide +kernel⟩
private theorem SignsF2N224L232 : Done (-1) corner2 232 4 := ⟨by decide +kernel⟩
private theorem SignsF2N224L236 : Done (-1) corner2 236 4 := ⟨by decide +kernel⟩
private theorem SignsF2N224L240 : Done (-1) corner2 240 4 := ⟨by decide +kernel⟩
private theorem SignsF2N224L244 : Done (-1) corner2 244 4 := ⟨by decide +kernel⟩
private theorem SignsF2N224L248 : Done (-1) corner2 248 4 := ⟨by decide +kernel⟩
private theorem SignsF2N224L252 : Done (-1) corner2 252 4 := ⟨by decide +kernel⟩

theorem SignsF2N224 : Done (-1) corner2 224 32 :=
  (Done.join (Done.join (Done.join SignsF2N224L224 SignsF2N224L228) (Done.join SignsF2N224L232 SignsF2N224L236)) (Done.join (Done.join SignsF2N224L240 SignsF2N224L244) (Done.join SignsF2N224L248 SignsF2N224L252)))

#print axioms FivePairs.Reachable.SignsF2N224
end FivePairs.Reachable
