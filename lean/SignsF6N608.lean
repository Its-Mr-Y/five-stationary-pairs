module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N608L608 : Done (1) corner6 608 4 := ⟨by decide +kernel⟩
private theorem SignsF6N608L612 : Done (1) corner6 612 4 := ⟨by decide +kernel⟩
private theorem SignsF6N608L616 : Done (1) corner6 616 4 := ⟨by decide +kernel⟩
private theorem SignsF6N608L620 : Done (1) corner6 620 4 := ⟨by decide +kernel⟩
private theorem SignsF6N608L624 : Done (1) corner6 624 4 := ⟨by decide +kernel⟩
private theorem SignsF6N608L628 : Done (1) corner6 628 4 := ⟨by decide +kernel⟩
private theorem SignsF6N608L632 : Done (1) corner6 632 4 := ⟨by decide +kernel⟩
private theorem SignsF6N608L636 : Done (1) corner6 636 4 := ⟨by decide +kernel⟩

theorem SignsF6N608 : Done (1) corner6 608 32 :=
  (Done.join (Done.join (Done.join SignsF6N608L608 SignsF6N608L612) (Done.join SignsF6N608L616 SignsF6N608L620)) (Done.join (Done.join SignsF6N608L624 SignsF6N608L628) (Done.join SignsF6N608L632 SignsF6N608L636)))

#print axioms FivePairs.Reachable.SignsF6N608
end FivePairs.Reachable
