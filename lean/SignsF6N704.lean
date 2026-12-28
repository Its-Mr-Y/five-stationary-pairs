module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N704L704 : Done (1) corner6 704 4 := ⟨by decide +kernel⟩
private theorem SignsF6N704L708 : Done (1) corner6 708 4 := ⟨by decide +kernel⟩
private theorem SignsF6N704L712 : Done (1) corner6 712 4 := ⟨by decide +kernel⟩
private theorem SignsF6N704L716 : Done (1) corner6 716 4 := ⟨by decide +kernel⟩
private theorem SignsF6N704L720 : Done (1) corner6 720 4 := ⟨by decide +kernel⟩
private theorem SignsF6N704L724 : Done (1) corner6 724 4 := ⟨by decide +kernel⟩
private theorem SignsF6N704L728 : Done (1) corner6 728 4 := ⟨by decide +kernel⟩
private theorem SignsF6N704L732 : Done (1) corner6 732 4 := ⟨by decide +kernel⟩

theorem SignsF6N704 : Done (1) corner6 704 32 :=
  (Done.join (Done.join (Done.join SignsF6N704L704 SignsF6N704L708) (Done.join SignsF6N704L712 SignsF6N704L716)) (Done.join (Done.join SignsF6N704L720 SignsF6N704L724) (Done.join SignsF6N704L728 SignsF6N704L732)))

#print axioms FivePairs.Reachable.SignsF6N704
end FivePairs.Reachable
