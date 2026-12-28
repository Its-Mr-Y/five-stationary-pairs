module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N320L320 : Done (-1) corner2 320 4 := ⟨by decide +kernel⟩
private theorem SignsF2N320L324 : Done (-1) corner2 324 4 := ⟨by decide +kernel⟩
private theorem SignsF2N320L328 : Done (-1) corner2 328 4 := ⟨by decide +kernel⟩
private theorem SignsF2N320L332 : Done (-1) corner2 332 4 := ⟨by decide +kernel⟩
private theorem SignsF2N320L336 : Done (-1) corner2 336 4 := ⟨by decide +kernel⟩
private theorem SignsF2N320L340 : Done (-1) corner2 340 4 := ⟨by decide +kernel⟩
private theorem SignsF2N320L344 : Done (-1) corner2 344 4 := ⟨by decide +kernel⟩
private theorem SignsF2N320L348 : Done (-1) corner2 348 4 := ⟨by decide +kernel⟩

theorem SignsF2N320 : Done (-1) corner2 320 32 :=
  (Done.join (Done.join (Done.join SignsF2N320L320 SignsF2N320L324) (Done.join SignsF2N320L328 SignsF2N320L332)) (Done.join (Done.join SignsF2N320L336 SignsF2N320L340) (Done.join SignsF2N320L344 SignsF2N320L348)))

#print axioms FivePairs.Reachable.SignsF2N320
end FivePairs.Reachable
