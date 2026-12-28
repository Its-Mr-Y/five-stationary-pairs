module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N512L512 : Done (1) corner6 512 4 := ⟨by decide +kernel⟩
private theorem SignsF6N512L516 : Done (1) corner6 516 4 := ⟨by decide +kernel⟩
private theorem SignsF6N512L520 : Done (1) corner6 520 4 := ⟨by decide +kernel⟩
private theorem SignsF6N512L524 : Done (1) corner6 524 4 := ⟨by decide +kernel⟩
private theorem SignsF6N512L528 : Done (1) corner6 528 4 := ⟨by decide +kernel⟩
private theorem SignsF6N512L532 : Done (1) corner6 532 4 := ⟨by decide +kernel⟩
private theorem SignsF6N512L536 : Done (1) corner6 536 4 := ⟨by decide +kernel⟩
private theorem SignsF6N512L540 : Done (1) corner6 540 4 := ⟨by decide +kernel⟩

theorem SignsF6N512 : Done (1) corner6 512 32 :=
  (Done.join (Done.join (Done.join SignsF6N512L512 SignsF6N512L516) (Done.join SignsF6N512L520 SignsF6N512L524)) (Done.join (Done.join SignsF6N512L528 SignsF6N512L532) (Done.join SignsF6N512L536 SignsF6N512L540)))

#print axioms FivePairs.Reachable.SignsF6N512
end FivePairs.Reachable
