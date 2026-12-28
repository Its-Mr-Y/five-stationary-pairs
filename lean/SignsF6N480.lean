module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N480L480 : Done (1) corner6 480 4 := ⟨by decide +kernel⟩
private theorem SignsF6N480L484 : Done (1) corner6 484 4 := ⟨by decide +kernel⟩
private theorem SignsF6N480L488 : Done (1) corner6 488 4 := ⟨by decide +kernel⟩
private theorem SignsF6N480L492 : Done (1) corner6 492 4 := ⟨by decide +kernel⟩
private theorem SignsF6N480L496 : Done (1) corner6 496 4 := ⟨by decide +kernel⟩
private theorem SignsF6N480L500 : Done (1) corner6 500 4 := ⟨by decide +kernel⟩
private theorem SignsF6N480L504 : Done (1) corner6 504 4 := ⟨by decide +kernel⟩
private theorem SignsF6N480L508 : Done (1) corner6 508 4 := ⟨by decide +kernel⟩

theorem SignsF6N480 : Done (1) corner6 480 32 :=
  (Done.join (Done.join (Done.join SignsF6N480L480 SignsF6N480L484) (Done.join SignsF6N480L488 SignsF6N480L492)) (Done.join (Done.join SignsF6N480L496 SignsF6N480L500) (Done.join SignsF6N480L504 SignsF6N480L508)))

#print axioms FivePairs.Reachable.SignsF6N480
end FivePairs.Reachable
