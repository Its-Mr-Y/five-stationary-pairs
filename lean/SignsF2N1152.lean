module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N1152L1152 : Done (-1) corner2 1152 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1152L1156 : Done (-1) corner2 1156 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1152L1160 : Done (-1) corner2 1160 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1152L1164 : Done (-1) corner2 1164 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1152L1168 : Done (-1) corner2 1168 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1152L1172 : Done (-1) corner2 1172 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1152L1176 : Done (-1) corner2 1176 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1152L1180 : Done (-1) corner2 1180 4 := ⟨by decide +kernel⟩

theorem SignsF2N1152 : Done (-1) corner2 1152 32 :=
  (Done.join (Done.join (Done.join SignsF2N1152L1152 SignsF2N1152L1156) (Done.join SignsF2N1152L1160 SignsF2N1152L1164)) (Done.join (Done.join SignsF2N1152L1168 SignsF2N1152L1172) (Done.join SignsF2N1152L1176 SignsF2N1152L1180)))

#print axioms FivePairs.Reachable.SignsF2N1152
end FivePairs.Reachable
