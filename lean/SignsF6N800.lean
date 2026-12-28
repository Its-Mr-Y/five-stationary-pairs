module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N800L800 : Done (1) corner6 800 4 := ⟨by decide +kernel⟩
private theorem SignsF6N800L804 : Done (1) corner6 804 4 := ⟨by decide +kernel⟩
private theorem SignsF6N800L808 : Done (1) corner6 808 4 := ⟨by decide +kernel⟩
private theorem SignsF6N800L812 : Done (1) corner6 812 4 := ⟨by decide +kernel⟩
private theorem SignsF6N800L816 : Done (1) corner6 816 4 := ⟨by decide +kernel⟩
private theorem SignsF6N800L820 : Done (1) corner6 820 4 := ⟨by decide +kernel⟩
private theorem SignsF6N800L824 : Done (1) corner6 824 4 := ⟨by decide +kernel⟩
private theorem SignsF6N800L828 : Done (1) corner6 828 4 := ⟨by decide +kernel⟩

theorem SignsF6N800 : Done (1) corner6 800 32 :=
  (Done.join (Done.join (Done.join SignsF6N800L800 SignsF6N800L804) (Done.join SignsF6N800L808 SignsF6N800L812)) (Done.join (Done.join SignsF6N800L816 SignsF6N800L820) (Done.join SignsF6N800L824 SignsF6N800L828)))

#print axioms FivePairs.Reachable.SignsF6N800
end FivePairs.Reachable
