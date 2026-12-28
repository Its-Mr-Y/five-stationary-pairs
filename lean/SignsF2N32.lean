module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N32L32 : Done (-1) corner2 32 4 := ⟨by decide +kernel⟩
private theorem SignsF2N32L36 : Done (-1) corner2 36 4 := ⟨by decide +kernel⟩
private theorem SignsF2N32L40 : Done (-1) corner2 40 4 := ⟨by decide +kernel⟩
private theorem SignsF2N32L44 : Done (-1) corner2 44 4 := ⟨by decide +kernel⟩
private theorem SignsF2N32L48 : Done (-1) corner2 48 4 := ⟨by decide +kernel⟩
private theorem SignsF2N32L52 : Done (-1) corner2 52 4 := ⟨by decide +kernel⟩
private theorem SignsF2N32L56 : Done (-1) corner2 56 4 := ⟨by decide +kernel⟩
private theorem SignsF2N32L60 : Done (-1) corner2 60 4 := ⟨by decide +kernel⟩

theorem SignsF2N32 : Done (-1) corner2 32 32 :=
  (Done.join (Done.join (Done.join SignsF2N32L32 SignsF2N32L36) (Done.join SignsF2N32L40 SignsF2N32L44)) (Done.join (Done.join SignsF2N32L48 SignsF2N32L52) (Done.join SignsF2N32L56 SignsF2N32L60)))

#print axioms FivePairs.Reachable.SignsF2N32
end FivePairs.Reachable
