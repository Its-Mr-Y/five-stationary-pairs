module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N800L800 : Done (-1) corner2 800 4 := ⟨by decide +kernel⟩
private theorem SignsF2N800L804 : Done (-1) corner2 804 4 := ⟨by decide +kernel⟩
private theorem SignsF2N800L808 : Done (-1) corner2 808 4 := ⟨by decide +kernel⟩
private theorem SignsF2N800L812 : Done (-1) corner2 812 4 := ⟨by decide +kernel⟩
private theorem SignsF2N800L816 : Done (-1) corner2 816 4 := ⟨by decide +kernel⟩
private theorem SignsF2N800L820 : Done (-1) corner2 820 4 := ⟨by decide +kernel⟩
private theorem SignsF2N800L824 : Done (-1) corner2 824 4 := ⟨by decide +kernel⟩
private theorem SignsF2N800L828 : Done (-1) corner2 828 4 := ⟨by decide +kernel⟩

theorem SignsF2N800 : Done (-1) corner2 800 32 :=
  (Done.join (Done.join (Done.join SignsF2N800L800 SignsF2N800L804) (Done.join SignsF2N800L808 SignsF2N800L812)) (Done.join (Done.join SignsF2N800L816 SignsF2N800L820) (Done.join SignsF2N800L824 SignsF2N800L828)))

#print axioms FivePairs.Reachable.SignsF2N800
end FivePairs.Reachable
