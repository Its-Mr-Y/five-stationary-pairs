module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N416L416 : Done (-1) corner2 416 4 := ⟨by decide +kernel⟩
private theorem SignsF2N416L420 : Done (-1) corner2 420 4 := ⟨by decide +kernel⟩
private theorem SignsF2N416L424 : Done (-1) corner2 424 4 := ⟨by decide +kernel⟩
private theorem SignsF2N416L428 : Done (-1) corner2 428 4 := ⟨by decide +kernel⟩
private theorem SignsF2N416L432 : Done (-1) corner2 432 4 := ⟨by decide +kernel⟩
private theorem SignsF2N416L436 : Done (-1) corner2 436 4 := ⟨by decide +kernel⟩
private theorem SignsF2N416L440 : Done (-1) corner2 440 4 := ⟨by decide +kernel⟩
private theorem SignsF2N416L444 : Done (-1) corner2 444 4 := ⟨by decide +kernel⟩

theorem SignsF2N416 : Done (-1) corner2 416 32 :=
  (Done.join (Done.join (Done.join SignsF2N416L416 SignsF2N416L420) (Done.join SignsF2N416L424 SignsF2N416L428)) (Done.join (Done.join SignsF2N416L432 SignsF2N416L436) (Done.join SignsF2N416L440 SignsF2N416L444)))

#print axioms FivePairs.Reachable.SignsF2N416
end FivePairs.Reachable
