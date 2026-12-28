module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N736L736 : Done (-1) corner2 736 4 := ⟨by decide +kernel⟩
private theorem SignsF2N736L740 : Done (-1) corner2 740 4 := ⟨by decide +kernel⟩
private theorem SignsF2N736L744 : Done (-1) corner2 744 4 := ⟨by decide +kernel⟩
private theorem SignsF2N736L748 : Done (-1) corner2 748 4 := ⟨by decide +kernel⟩
private theorem SignsF2N736L752 : Done (-1) corner2 752 4 := ⟨by decide +kernel⟩
private theorem SignsF2N736L756 : Done (-1) corner2 756 4 := ⟨by decide +kernel⟩
private theorem SignsF2N736L760 : Done (-1) corner2 760 4 := ⟨by decide +kernel⟩
private theorem SignsF2N736L764 : Done (-1) corner2 764 4 := ⟨by decide +kernel⟩

theorem SignsF2N736 : Done (-1) corner2 736 32 :=
  (Done.join (Done.join (Done.join SignsF2N736L736 SignsF2N736L740) (Done.join SignsF2N736L744 SignsF2N736L748)) (Done.join (Done.join SignsF2N736L752 SignsF2N736L756) (Done.join SignsF2N736L760 SignsF2N736L764)))

#print axioms FivePairs.Reachable.SignsF2N736
end FivePairs.Reachable
