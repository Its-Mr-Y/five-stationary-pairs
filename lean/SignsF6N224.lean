module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N224L224 : Done (1) corner6 224 4 := ⟨by decide +kernel⟩
private theorem SignsF6N224L228 : Done (1) corner6 228 4 := ⟨by decide +kernel⟩
private theorem SignsF6N224L232 : Done (1) corner6 232 4 := ⟨by decide +kernel⟩
private theorem SignsF6N224L236 : Done (1) corner6 236 4 := ⟨by decide +kernel⟩
private theorem SignsF6N224L240 : Done (1) corner6 240 4 := ⟨by decide +kernel⟩
private theorem SignsF6N224L244 : Done (1) corner6 244 4 := ⟨by decide +kernel⟩
private theorem SignsF6N224L248 : Done (1) corner6 248 4 := ⟨by decide +kernel⟩
private theorem SignsF6N224L252 : Done (1) corner6 252 4 := ⟨by decide +kernel⟩

theorem SignsF6N224 : Done (1) corner6 224 32 :=
  (Done.join (Done.join (Done.join SignsF6N224L224 SignsF6N224L228) (Done.join SignsF6N224L232 SignsF6N224L236)) (Done.join (Done.join SignsF6N224L240 SignsF6N224L244) (Done.join SignsF6N224L248 SignsF6N224L252)))

#print axioms FivePairs.Reachable.SignsF6N224
end FivePairs.Reachable
