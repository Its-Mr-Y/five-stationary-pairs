module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N1216L1216 : Done (-1) corner2 1216 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1216L1220 : Done (-1) corner2 1220 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1216L1224 : Done (-1) corner2 1224 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1216L1228 : Done (-1) corner2 1228 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1216L1232 : Done (-1) corner2 1232 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1216L1236 : Done (-1) corner2 1236 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1216L1240 : Done (-1) corner2 1240 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1216L1244 : Done (-1) corner2 1244 4 := ⟨by decide +kernel⟩

theorem SignsF2N1216 : Done (-1) corner2 1216 32 :=
  (Done.join (Done.join (Done.join SignsF2N1216L1216 SignsF2N1216L1220) (Done.join SignsF2N1216L1224 SignsF2N1216L1228)) (Done.join (Done.join SignsF2N1216L1232 SignsF2N1216L1236) (Done.join SignsF2N1216L1240 SignsF2N1216L1244)))

#print axioms FivePairs.Reachable.SignsF2N1216
end FivePairs.Reachable
