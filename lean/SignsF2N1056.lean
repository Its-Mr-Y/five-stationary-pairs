module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N1056L1056 : Done (-1) corner2 1056 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1056L1060 : Done (-1) corner2 1060 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1056L1064 : Done (-1) corner2 1064 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1056L1068 : Done (-1) corner2 1068 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1056L1072 : Done (-1) corner2 1072 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1056L1076 : Done (-1) corner2 1076 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1056L1080 : Done (-1) corner2 1080 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1056L1084 : Done (-1) corner2 1084 4 := ⟨by decide +kernel⟩

theorem SignsF2N1056 : Done (-1) corner2 1056 32 :=
  (Done.join (Done.join (Done.join SignsF2N1056L1056 SignsF2N1056L1060) (Done.join SignsF2N1056L1064 SignsF2N1056L1068)) (Done.join (Done.join SignsF2N1056L1072 SignsF2N1056L1076) (Done.join SignsF2N1056L1080 SignsF2N1056L1084)))

#print axioms FivePairs.Reachable.SignsF2N1056
end FivePairs.Reachable
