module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N352L352 : Done (-1) corner2 352 4 := ⟨by decide +kernel⟩
private theorem SignsF2N352L356 : Done (-1) corner2 356 4 := ⟨by decide +kernel⟩
private theorem SignsF2N352L360 : Done (-1) corner2 360 4 := ⟨by decide +kernel⟩
private theorem SignsF2N352L364 : Done (-1) corner2 364 4 := ⟨by decide +kernel⟩
private theorem SignsF2N352L368 : Done (-1) corner2 368 4 := ⟨by decide +kernel⟩
private theorem SignsF2N352L372 : Done (-1) corner2 372 4 := ⟨by decide +kernel⟩
private theorem SignsF2N352L376 : Done (-1) corner2 376 4 := ⟨by decide +kernel⟩
private theorem SignsF2N352L380 : Done (-1) corner2 380 4 := ⟨by decide +kernel⟩

theorem SignsF2N352 : Done (-1) corner2 352 32 :=
  (Done.join (Done.join (Done.join SignsF2N352L352 SignsF2N352L356) (Done.join SignsF2N352L360 SignsF2N352L364)) (Done.join (Done.join SignsF2N352L368 SignsF2N352L372) (Done.join SignsF2N352L376 SignsF2N352L380)))

#print axioms FivePairs.Reachable.SignsF2N352
end FivePairs.Reachable
