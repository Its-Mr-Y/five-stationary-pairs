module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N192L192 : Done (-1) corner2 192 4 := ⟨by decide +kernel⟩
private theorem SignsF2N192L196 : Done (-1) corner2 196 4 := ⟨by decide +kernel⟩
private theorem SignsF2N192L200 : Done (-1) corner2 200 4 := ⟨by decide +kernel⟩
private theorem SignsF2N192L204 : Done (-1) corner2 204 4 := ⟨by decide +kernel⟩
private theorem SignsF2N192L208 : Done (-1) corner2 208 4 := ⟨by decide +kernel⟩
private theorem SignsF2N192L212 : Done (-1) corner2 212 4 := ⟨by decide +kernel⟩
private theorem SignsF2N192L216 : Done (-1) corner2 216 4 := ⟨by decide +kernel⟩
private theorem SignsF2N192L220 : Done (-1) corner2 220 4 := ⟨by decide +kernel⟩

theorem SignsF2N192 : Done (-1) corner2 192 32 :=
  (Done.join (Done.join (Done.join SignsF2N192L192 SignsF2N192L196) (Done.join SignsF2N192L200 SignsF2N192L204)) (Done.join (Done.join SignsF2N192L208 SignsF2N192L212) (Done.join SignsF2N192L216 SignsF2N192L220)))

#print axioms FivePairs.Reachable.SignsF2N192
end FivePairs.Reachable
