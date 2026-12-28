module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N1088L1088 : Done (-1) corner2 1088 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1088L1092 : Done (-1) corner2 1092 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1088L1096 : Done (-1) corner2 1096 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1088L1100 : Done (-1) corner2 1100 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1088L1104 : Done (-1) corner2 1104 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1088L1108 : Done (-1) corner2 1108 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1088L1112 : Done (-1) corner2 1112 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1088L1116 : Done (-1) corner2 1116 4 := ⟨by decide +kernel⟩

theorem SignsF2N1088 : Done (-1) corner2 1088 32 :=
  (Done.join (Done.join (Done.join SignsF2N1088L1088 SignsF2N1088L1092) (Done.join SignsF2N1088L1096 SignsF2N1088L1100)) (Done.join (Done.join SignsF2N1088L1104 SignsF2N1088L1108) (Done.join SignsF2N1088L1112 SignsF2N1088L1116)))

#print axioms FivePairs.Reachable.SignsF2N1088
end FivePairs.Reachable
