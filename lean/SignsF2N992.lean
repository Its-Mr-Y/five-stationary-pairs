module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N992L992 : Done (-1) corner2 992 4 := ⟨by decide +kernel⟩
private theorem SignsF2N992L996 : Done (-1) corner2 996 4 := ⟨by decide +kernel⟩
private theorem SignsF2N992L1000 : Done (-1) corner2 1000 4 := ⟨by decide +kernel⟩
private theorem SignsF2N992L1004 : Done (-1) corner2 1004 4 := ⟨by decide +kernel⟩
private theorem SignsF2N992L1008 : Done (-1) corner2 1008 4 := ⟨by decide +kernel⟩
private theorem SignsF2N992L1012 : Done (-1) corner2 1012 4 := ⟨by decide +kernel⟩
private theorem SignsF2N992L1016 : Done (-1) corner2 1016 4 := ⟨by decide +kernel⟩
private theorem SignsF2N992L1020 : Done (-1) corner2 1020 4 := ⟨by decide +kernel⟩

theorem SignsF2N992 : Done (-1) corner2 992 32 :=
  (Done.join (Done.join (Done.join SignsF2N992L992 SignsF2N992L996) (Done.join SignsF2N992L1000 SignsF2N992L1004)) (Done.join (Done.join SignsF2N992L1008 SignsF2N992L1012) (Done.join SignsF2N992L1016 SignsF2N992L1020)))

#print axioms FivePairs.Reachable.SignsF2N992
end FivePairs.Reachable
