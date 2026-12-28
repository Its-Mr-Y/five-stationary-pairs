module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N192L192 : Done (1) corner6 192 4 := ⟨by decide +kernel⟩
private theorem SignsF6N192L196 : Done (1) corner6 196 4 := ⟨by decide +kernel⟩
private theorem SignsF6N192L200 : Done (1) corner6 200 4 := ⟨by decide +kernel⟩
private theorem SignsF6N192L204 : Done (1) corner6 204 4 := ⟨by decide +kernel⟩
private theorem SignsF6N192L208 : Done (1) corner6 208 4 := ⟨by decide +kernel⟩
private theorem SignsF6N192L212 : Done (1) corner6 212 4 := ⟨by decide +kernel⟩
private theorem SignsF6N192L216 : Done (1) corner6 216 4 := ⟨by decide +kernel⟩
private theorem SignsF6N192L220 : Done (1) corner6 220 4 := ⟨by decide +kernel⟩

theorem SignsF6N192 : Done (1) corner6 192 32 :=
  (Done.join (Done.join (Done.join SignsF6N192L192 SignsF6N192L196) (Done.join SignsF6N192L200 SignsF6N192L204)) (Done.join (Done.join SignsF6N192L208 SignsF6N192L212) (Done.join SignsF6N192L216 SignsF6N192L220)))

#print axioms FivePairs.Reachable.SignsF6N192
end FivePairs.Reachable
