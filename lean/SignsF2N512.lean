module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N512L512 : Done (-1) corner2 512 4 := ⟨by decide +kernel⟩
private theorem SignsF2N512L516 : Done (-1) corner2 516 4 := ⟨by decide +kernel⟩
private theorem SignsF2N512L520 : Done (-1) corner2 520 4 := ⟨by decide +kernel⟩
private theorem SignsF2N512L524 : Done (-1) corner2 524 4 := ⟨by decide +kernel⟩
private theorem SignsF2N512L528 : Done (-1) corner2 528 4 := ⟨by decide +kernel⟩
private theorem SignsF2N512L532 : Done (-1) corner2 532 4 := ⟨by decide +kernel⟩
private theorem SignsF2N512L536 : Done (-1) corner2 536 4 := ⟨by decide +kernel⟩
private theorem SignsF2N512L540 : Done (-1) corner2 540 4 := ⟨by decide +kernel⟩

theorem SignsF2N512 : Done (-1) corner2 512 32 :=
  (Done.join (Done.join (Done.join SignsF2N512L512 SignsF2N512L516) (Done.join SignsF2N512L520 SignsF2N512L524)) (Done.join (Done.join SignsF2N512L528 SignsF2N512L532) (Done.join SignsF2N512L536 SignsF2N512L540)))

#print axioms FivePairs.Reachable.SignsF2N512
end FivePairs.Reachable
