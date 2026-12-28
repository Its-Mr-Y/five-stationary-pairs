module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N832L832 : Done (1) corner6 832 4 := ⟨by decide +kernel⟩
private theorem SignsF6N832L836 : Done (1) corner6 836 4 := ⟨by decide +kernel⟩
private theorem SignsF6N832L840 : Done (1) corner6 840 4 := ⟨by decide +kernel⟩

theorem SignsF6N832 : Done (1) corner6 832 12 :=
  (Done.join SignsF6N832L832 (Done.join SignsF6N832L836 SignsF6N832L840))

#print axioms FivePairs.Reachable.SignsF6N832
end FivePairs.Reachable
