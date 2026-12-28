module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N768L768 : Done (-1) corner2 768 4 := ⟨by decide +kernel⟩
private theorem SignsF2N768L772 : Done (-1) corner2 772 4 := ⟨by decide +kernel⟩
private theorem SignsF2N768L776 : Done (-1) corner2 776 4 := ⟨by decide +kernel⟩
private theorem SignsF2N768L780 : Done (-1) corner2 780 4 := ⟨by decide +kernel⟩
private theorem SignsF2N768L784 : Done (-1) corner2 784 4 := ⟨by decide +kernel⟩
private theorem SignsF2N768L788 : Done (-1) corner2 788 4 := ⟨by decide +kernel⟩
private theorem SignsF2N768L792 : Done (-1) corner2 792 4 := ⟨by decide +kernel⟩
private theorem SignsF2N768L796 : Done (-1) corner2 796 4 := ⟨by decide +kernel⟩

theorem SignsF2N768 : Done (-1) corner2 768 32 :=
  (Done.join (Done.join (Done.join SignsF2N768L768 SignsF2N768L772) (Done.join SignsF2N768L776 SignsF2N768L780)) (Done.join (Done.join SignsF2N768L784 SignsF2N768L788) (Done.join SignsF2N768L792 SignsF2N768L796)))

#print axioms FivePairs.Reachable.SignsF2N768
end FivePairs.Reachable
