module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N0L0 : Done (-1) corner2 0 4 := ⟨by decide +kernel⟩
private theorem SignsF2N0L4 : Done (-1) corner2 4 4 := ⟨by decide +kernel⟩
private theorem SignsF2N0L8 : Done (-1) corner2 8 4 := ⟨by decide +kernel⟩
private theorem SignsF2N0L12 : Done (-1) corner2 12 4 := ⟨by decide +kernel⟩
private theorem SignsF2N0L16 : Done (-1) corner2 16 4 := ⟨by decide +kernel⟩
private theorem SignsF2N0L20 : Done (-1) corner2 20 4 := ⟨by decide +kernel⟩
private theorem SignsF2N0L24 : Done (-1) corner2 24 4 := ⟨by decide +kernel⟩
private theorem SignsF2N0L28 : Done (-1) corner2 28 4 := ⟨by decide +kernel⟩

theorem SignsF2N0 : Done (-1) corner2 0 32 :=
  (Done.join (Done.join (Done.join SignsF2N0L0 SignsF2N0L4) (Done.join SignsF2N0L8 SignsF2N0L12)) (Done.join (Done.join SignsF2N0L16 SignsF2N0L20) (Done.join SignsF2N0L24 SignsF2N0L28)))

#print axioms FivePairs.Reachable.SignsF2N0
end FivePairs.Reachable
