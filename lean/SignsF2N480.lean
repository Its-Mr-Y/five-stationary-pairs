module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N480L480 : Done (-1) corner2 480 4 := ⟨by decide +kernel⟩
private theorem SignsF2N480L484 : Done (-1) corner2 484 4 := ⟨by decide +kernel⟩
private theorem SignsF2N480L488 : Done (-1) corner2 488 4 := ⟨by decide +kernel⟩
private theorem SignsF2N480L492 : Done (-1) corner2 492 4 := ⟨by decide +kernel⟩
private theorem SignsF2N480L496 : Done (-1) corner2 496 4 := ⟨by decide +kernel⟩
private theorem SignsF2N480L500 : Done (-1) corner2 500 4 := ⟨by decide +kernel⟩
private theorem SignsF2N480L504 : Done (-1) corner2 504 4 := ⟨by decide +kernel⟩
private theorem SignsF2N480L508 : Done (-1) corner2 508 4 := ⟨by decide +kernel⟩

theorem SignsF2N480 : Done (-1) corner2 480 32 :=
  (Done.join (Done.join (Done.join SignsF2N480L480 SignsF2N480L484) (Done.join SignsF2N480L488 SignsF2N480L492)) (Done.join (Done.join SignsF2N480L496 SignsF2N480L500) (Done.join SignsF2N480L504 SignsF2N480L508)))

#print axioms FivePairs.Reachable.SignsF2N480
end FivePairs.Reachable
