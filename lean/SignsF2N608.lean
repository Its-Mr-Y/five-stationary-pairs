module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N608L608 : Done (-1) corner2 608 4 := ⟨by decide +kernel⟩
private theorem SignsF2N608L612 : Done (-1) corner2 612 4 := ⟨by decide +kernel⟩
private theorem SignsF2N608L616 : Done (-1) corner2 616 4 := ⟨by decide +kernel⟩
private theorem SignsF2N608L620 : Done (-1) corner2 620 4 := ⟨by decide +kernel⟩
private theorem SignsF2N608L624 : Done (-1) corner2 624 4 := ⟨by decide +kernel⟩
private theorem SignsF2N608L628 : Done (-1) corner2 628 4 := ⟨by decide +kernel⟩
private theorem SignsF2N608L632 : Done (-1) corner2 632 4 := ⟨by decide +kernel⟩
private theorem SignsF2N608L636 : Done (-1) corner2 636 4 := ⟨by decide +kernel⟩

theorem SignsF2N608 : Done (-1) corner2 608 32 :=
  (Done.join (Done.join (Done.join SignsF2N608L608 SignsF2N608L612) (Done.join SignsF2N608L616 SignsF2N608L620)) (Done.join (Done.join SignsF2N608L624 SignsF2N608L628) (Done.join SignsF2N608L632 SignsF2N608L636)))

#print axioms FivePairs.Reachable.SignsF2N608
end FivePairs.Reachable
