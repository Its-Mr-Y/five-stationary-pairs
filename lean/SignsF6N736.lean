module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N736L736 : Done (1) corner6 736 4 := ⟨by decide +kernel⟩
private theorem SignsF6N736L740 : Done (1) corner6 740 4 := ⟨by decide +kernel⟩
private theorem SignsF6N736L744 : Done (1) corner6 744 4 := ⟨by decide +kernel⟩
private theorem SignsF6N736L748 : Done (1) corner6 748 4 := ⟨by decide +kernel⟩
private theorem SignsF6N736L752 : Done (1) corner6 752 4 := ⟨by decide +kernel⟩
private theorem SignsF6N736L756 : Done (1) corner6 756 4 := ⟨by decide +kernel⟩
private theorem SignsF6N736L760 : Done (1) corner6 760 4 := ⟨by decide +kernel⟩
private theorem SignsF6N736L764 : Done (1) corner6 764 4 := ⟨by decide +kernel⟩

theorem SignsF6N736 : Done (1) corner6 736 32 :=
  (Done.join (Done.join (Done.join SignsF6N736L736 SignsF6N736L740) (Done.join SignsF6N736L744 SignsF6N736L748)) (Done.join (Done.join SignsF6N736L752 SignsF6N736L756) (Done.join SignsF6N736L760 SignsF6N736L764)))

#print axioms FivePairs.Reachable.SignsF6N736
end FivePairs.Reachable
