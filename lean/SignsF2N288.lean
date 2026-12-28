module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N288L288 : Done (-1) corner2 288 4 := ⟨by decide +kernel⟩
private theorem SignsF2N288L292 : Done (-1) corner2 292 4 := ⟨by decide +kernel⟩
private theorem SignsF2N288L296 : Done (-1) corner2 296 4 := ⟨by decide +kernel⟩
private theorem SignsF2N288L300 : Done (-1) corner2 300 4 := ⟨by decide +kernel⟩
private theorem SignsF2N288L304 : Done (-1) corner2 304 4 := ⟨by decide +kernel⟩
private theorem SignsF2N288L308 : Done (-1) corner2 308 4 := ⟨by decide +kernel⟩
private theorem SignsF2N288L312 : Done (-1) corner2 312 4 := ⟨by decide +kernel⟩
private theorem SignsF2N288L316 : Done (-1) corner2 316 4 := ⟨by decide +kernel⟩

theorem SignsF2N288 : Done (-1) corner2 288 32 :=
  (Done.join (Done.join (Done.join SignsF2N288L288 SignsF2N288L292) (Done.join SignsF2N288L296 SignsF2N288L300)) (Done.join (Done.join SignsF2N288L304 SignsF2N288L308) (Done.join SignsF2N288L312 SignsF2N288L316)))

#print axioms FivePairs.Reachable.SignsF2N288
end FivePairs.Reachable
