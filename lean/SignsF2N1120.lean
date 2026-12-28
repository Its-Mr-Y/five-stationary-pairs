module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N1120L1120 : Done (-1) corner2 1120 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1120L1124 : Done (-1) corner2 1124 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1120L1128 : Done (-1) corner2 1128 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1120L1132 : Done (-1) corner2 1132 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1120L1136 : Done (-1) corner2 1136 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1120L1140 : Done (-1) corner2 1140 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1120L1144 : Done (-1) corner2 1144 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1120L1148 : Done (-1) corner2 1148 4 := ⟨by decide +kernel⟩

theorem SignsF2N1120 : Done (-1) corner2 1120 32 :=
  (Done.join (Done.join (Done.join SignsF2N1120L1120 SignsF2N1120L1124) (Done.join SignsF2N1120L1128 SignsF2N1120L1132)) (Done.join (Done.join SignsF2N1120L1136 SignsF2N1120L1140) (Done.join SignsF2N1120L1144 SignsF2N1120L1148)))

#print axioms FivePairs.Reachable.SignsF2N1120
end FivePairs.Reachable
