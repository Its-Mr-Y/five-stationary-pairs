module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N704L704 : Done (-1) corner2 704 4 := ⟨by decide +kernel⟩
private theorem SignsF2N704L708 : Done (-1) corner2 708 4 := ⟨by decide +kernel⟩
private theorem SignsF2N704L712 : Done (-1) corner2 712 4 := ⟨by decide +kernel⟩
private theorem SignsF2N704L716 : Done (-1) corner2 716 4 := ⟨by decide +kernel⟩
private theorem SignsF2N704L720 : Done (-1) corner2 720 4 := ⟨by decide +kernel⟩
private theorem SignsF2N704L724 : Done (-1) corner2 724 4 := ⟨by decide +kernel⟩
private theorem SignsF2N704L728 : Done (-1) corner2 728 4 := ⟨by decide +kernel⟩
private theorem SignsF2N704L732 : Done (-1) corner2 732 4 := ⟨by decide +kernel⟩

theorem SignsF2N704 : Done (-1) corner2 704 32 :=
  (Done.join (Done.join (Done.join SignsF2N704L704 SignsF2N704L708) (Done.join SignsF2N704L712 SignsF2N704L716)) (Done.join (Done.join SignsF2N704L720 SignsF2N704L724) (Done.join SignsF2N704L728 SignsF2N704L732)))

#print axioms FivePairs.Reachable.SignsF2N704
end FivePairs.Reachable
