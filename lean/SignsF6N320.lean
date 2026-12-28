module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N320L320 : Done (1) corner6 320 4 := ⟨by decide +kernel⟩
private theorem SignsF6N320L324 : Done (1) corner6 324 4 := ⟨by decide +kernel⟩
private theorem SignsF6N320L328 : Done (1) corner6 328 4 := ⟨by decide +kernel⟩
private theorem SignsF6N320L332 : Done (1) corner6 332 4 := ⟨by decide +kernel⟩
private theorem SignsF6N320L336 : Done (1) corner6 336 4 := ⟨by decide +kernel⟩
private theorem SignsF6N320L340 : Done (1) corner6 340 4 := ⟨by decide +kernel⟩
private theorem SignsF6N320L344 : Done (1) corner6 344 4 := ⟨by decide +kernel⟩
private theorem SignsF6N320L348 : Done (1) corner6 348 4 := ⟨by decide +kernel⟩

theorem SignsF6N320 : Done (1) corner6 320 32 :=
  (Done.join (Done.join (Done.join SignsF6N320L320 SignsF6N320L324) (Done.join SignsF6N320L328 SignsF6N320L332)) (Done.join (Done.join SignsF6N320L336 SignsF6N320L340) (Done.join SignsF6N320L344 SignsF6N320L348)))

#print axioms FivePairs.Reachable.SignsF6N320
end FivePairs.Reachable
