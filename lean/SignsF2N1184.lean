module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N1184L1184 : Done (-1) corner2 1184 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1184L1188 : Done (-1) corner2 1188 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1184L1192 : Done (-1) corner2 1192 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1184L1196 : Done (-1) corner2 1196 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1184L1200 : Done (-1) corner2 1200 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1184L1204 : Done (-1) corner2 1204 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1184L1208 : Done (-1) corner2 1208 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1184L1212 : Done (-1) corner2 1212 4 := ⟨by decide +kernel⟩

theorem SignsF2N1184 : Done (-1) corner2 1184 32 :=
  (Done.join (Done.join (Done.join SignsF2N1184L1184 SignsF2N1184L1188) (Done.join SignsF2N1184L1192 SignsF2N1184L1196)) (Done.join (Done.join SignsF2N1184L1200 SignsF2N1184L1204) (Done.join SignsF2N1184L1208 SignsF2N1184L1212)))

#print axioms FivePairs.Reachable.SignsF2N1184
end FivePairs.Reachable
