module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N640L640 : Done (-1) corner2 640 4 := ⟨by decide +kernel⟩
private theorem SignsF2N640L644 : Done (-1) corner2 644 4 := ⟨by decide +kernel⟩
private theorem SignsF2N640L648 : Done (-1) corner2 648 4 := ⟨by decide +kernel⟩
private theorem SignsF2N640L652 : Done (-1) corner2 652 4 := ⟨by decide +kernel⟩
private theorem SignsF2N640L656 : Done (-1) corner2 656 4 := ⟨by decide +kernel⟩
private theorem SignsF2N640L660 : Done (-1) corner2 660 4 := ⟨by decide +kernel⟩
private theorem SignsF2N640L664 : Done (-1) corner2 664 4 := ⟨by decide +kernel⟩
private theorem SignsF2N640L668 : Done (-1) corner2 668 4 := ⟨by decide +kernel⟩

theorem SignsF2N640 : Done (-1) corner2 640 32 :=
  (Done.join (Done.join (Done.join SignsF2N640L640 SignsF2N640L644) (Done.join SignsF2N640L648 SignsF2N640L652)) (Done.join (Done.join SignsF2N640L656 SignsF2N640L660) (Done.join SignsF2N640L664 SignsF2N640L668)))

#print axioms FivePairs.Reachable.SignsF2N640
end FivePairs.Reachable
