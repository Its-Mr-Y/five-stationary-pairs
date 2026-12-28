module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N768L768 : Done (1) corner6 768 4 := ⟨by decide +kernel⟩
private theorem SignsF6N768L772 : Done (1) corner6 772 4 := ⟨by decide +kernel⟩
private theorem SignsF6N768L776 : Done (1) corner6 776 4 := ⟨by decide +kernel⟩
private theorem SignsF6N768L780 : Done (1) corner6 780 4 := ⟨by decide +kernel⟩
private theorem SignsF6N768L784 : Done (1) corner6 784 4 := ⟨by decide +kernel⟩
private theorem SignsF6N768L788 : Done (1) corner6 788 4 := ⟨by decide +kernel⟩
private theorem SignsF6N768L792 : Done (1) corner6 792 4 := ⟨by decide +kernel⟩
private theorem SignsF6N768L796 : Done (1) corner6 796 4 := ⟨by decide +kernel⟩

theorem SignsF6N768 : Done (1) corner6 768 32 :=
  (Done.join (Done.join (Done.join SignsF6N768L768 SignsF6N768L772) (Done.join SignsF6N768L776 SignsF6N768L780)) (Done.join (Done.join SignsF6N768L784 SignsF6N768L788) (Done.join SignsF6N768L792 SignsF6N768L796)))

#print axioms FivePairs.Reachable.SignsF6N768
end FivePairs.Reachable
