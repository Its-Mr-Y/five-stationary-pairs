module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N640L640 : Done (1) corner6 640 4 := ⟨by decide +kernel⟩
private theorem SignsF6N640L644 : Done (1) corner6 644 4 := ⟨by decide +kernel⟩
private theorem SignsF6N640L648 : Done (1) corner6 648 4 := ⟨by decide +kernel⟩
private theorem SignsF6N640L652 : Done (1) corner6 652 4 := ⟨by decide +kernel⟩
private theorem SignsF6N640L656 : Done (1) corner6 656 4 := ⟨by decide +kernel⟩
private theorem SignsF6N640L660 : Done (1) corner6 660 4 := ⟨by decide +kernel⟩
private theorem SignsF6N640L664 : Done (1) corner6 664 4 := ⟨by decide +kernel⟩
private theorem SignsF6N640L668 : Done (1) corner6 668 4 := ⟨by decide +kernel⟩

theorem SignsF6N640 : Done (1) corner6 640 32 :=
  (Done.join (Done.join (Done.join SignsF6N640L640 SignsF6N640L644) (Done.join SignsF6N640L648 SignsF6N640L652)) (Done.join (Done.join SignsF6N640L656 SignsF6N640L660) (Done.join SignsF6N640L664 SignsF6N640L668)))

#print axioms FivePairs.Reachable.SignsF6N640
end FivePairs.Reachable
