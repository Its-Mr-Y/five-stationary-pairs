module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N448L448 : Done (1) corner6 448 4 := ⟨by decide +kernel⟩
private theorem SignsF6N448L452 : Done (1) corner6 452 4 := ⟨by decide +kernel⟩
private theorem SignsF6N448L456 : Done (1) corner6 456 4 := ⟨by decide +kernel⟩
private theorem SignsF6N448L460 : Done (1) corner6 460 4 := ⟨by decide +kernel⟩
private theorem SignsF6N448L464 : Done (1) corner6 464 4 := ⟨by decide +kernel⟩
private theorem SignsF6N448L468 : Done (1) corner6 468 4 := ⟨by decide +kernel⟩
private theorem SignsF6N448L472 : Done (1) corner6 472 4 := ⟨by decide +kernel⟩
private theorem SignsF6N448L476 : Done (1) corner6 476 4 := ⟨by decide +kernel⟩

theorem SignsF6N448 : Done (1) corner6 448 32 :=
  (Done.join (Done.join (Done.join SignsF6N448L448 SignsF6N448L452) (Done.join SignsF6N448L456 SignsF6N448L460)) (Done.join (Done.join SignsF6N448L464 SignsF6N448L468) (Done.join SignsF6N448L472 SignsF6N448L476)))

#print axioms FivePairs.Reachable.SignsF6N448
end FivePairs.Reachable
