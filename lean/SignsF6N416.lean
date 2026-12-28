module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N416L416 : Done (1) corner6 416 4 := ⟨by decide +kernel⟩
private theorem SignsF6N416L420 : Done (1) corner6 420 4 := ⟨by decide +kernel⟩
private theorem SignsF6N416L424 : Done (1) corner6 424 4 := ⟨by decide +kernel⟩
private theorem SignsF6N416L428 : Done (1) corner6 428 4 := ⟨by decide +kernel⟩
private theorem SignsF6N416L432 : Done (1) corner6 432 4 := ⟨by decide +kernel⟩
private theorem SignsF6N416L436 : Done (1) corner6 436 4 := ⟨by decide +kernel⟩
private theorem SignsF6N416L440 : Done (1) corner6 440 4 := ⟨by decide +kernel⟩
private theorem SignsF6N416L444 : Done (1) corner6 444 4 := ⟨by decide +kernel⟩

theorem SignsF6N416 : Done (1) corner6 416 32 :=
  (Done.join (Done.join (Done.join SignsF6N416L416 SignsF6N416L420) (Done.join SignsF6N416L424 SignsF6N416L428)) (Done.join (Done.join SignsF6N416L432 SignsF6N416L436) (Done.join SignsF6N416L440 SignsF6N416L444)))

#print axioms FivePairs.Reachable.SignsF6N416
end FivePairs.Reachable
