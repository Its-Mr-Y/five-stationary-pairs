module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N160L160 : Done (1) corner6 160 4 := ⟨by decide +kernel⟩
private theorem SignsF6N160L164 : Done (1) corner6 164 4 := ⟨by decide +kernel⟩
private theorem SignsF6N160L168 : Done (1) corner6 168 4 := ⟨by decide +kernel⟩
private theorem SignsF6N160L172 : Done (1) corner6 172 4 := ⟨by decide +kernel⟩
private theorem SignsF6N160L176 : Done (1) corner6 176 4 := ⟨by decide +kernel⟩
private theorem SignsF6N160L180 : Done (1) corner6 180 4 := ⟨by decide +kernel⟩
private theorem SignsF6N160L184 : Done (1) corner6 184 4 := ⟨by decide +kernel⟩
private theorem SignsF6N160L188 : Done (1) corner6 188 4 := ⟨by decide +kernel⟩

theorem SignsF6N160 : Done (1) corner6 160 32 :=
  (Done.join (Done.join (Done.join SignsF6N160L160 SignsF6N160L164) (Done.join SignsF6N160L168 SignsF6N160L172)) (Done.join (Done.join SignsF6N160L176 SignsF6N160L180) (Done.join SignsF6N160L184 SignsF6N160L188)))

#print axioms FivePairs.Reachable.SignsF6N160
end FivePairs.Reachable
