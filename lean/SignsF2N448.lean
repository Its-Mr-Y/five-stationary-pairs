module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N448L448 : Done (-1) corner2 448 4 := ⟨by decide +kernel⟩
private theorem SignsF2N448L452 : Done (-1) corner2 452 4 := ⟨by decide +kernel⟩
private theorem SignsF2N448L456 : Done (-1) corner2 456 4 := ⟨by decide +kernel⟩
private theorem SignsF2N448L460 : Done (-1) corner2 460 4 := ⟨by decide +kernel⟩
private theorem SignsF2N448L464 : Done (-1) corner2 464 4 := ⟨by decide +kernel⟩
private theorem SignsF2N448L468 : Done (-1) corner2 468 4 := ⟨by decide +kernel⟩
private theorem SignsF2N448L472 : Done (-1) corner2 472 4 := ⟨by decide +kernel⟩
private theorem SignsF2N448L476 : Done (-1) corner2 476 4 := ⟨by decide +kernel⟩

theorem SignsF2N448 : Done (-1) corner2 448 32 :=
  (Done.join (Done.join (Done.join SignsF2N448L448 SignsF2N448L452) (Done.join SignsF2N448L456 SignsF2N448L460)) (Done.join (Done.join SignsF2N448L464 SignsF2N448L468) (Done.join SignsF2N448L472 SignsF2N448L476)))

#print axioms FivePairs.Reachable.SignsF2N448
end FivePairs.Reachable
