module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N288L288 : Done (1) corner6 288 4 := ⟨by decide +kernel⟩
private theorem SignsF6N288L292 : Done (1) corner6 292 4 := ⟨by decide +kernel⟩
private theorem SignsF6N288L296 : Done (1) corner6 296 4 := ⟨by decide +kernel⟩
private theorem SignsF6N288L300 : Done (1) corner6 300 4 := ⟨by decide +kernel⟩
private theorem SignsF6N288L304 : Done (1) corner6 304 4 := ⟨by decide +kernel⟩
private theorem SignsF6N288L308 : Done (1) corner6 308 4 := ⟨by decide +kernel⟩
private theorem SignsF6N288L312 : Done (1) corner6 312 4 := ⟨by decide +kernel⟩
private theorem SignsF6N288L316 : Done (1) corner6 316 4 := ⟨by decide +kernel⟩

theorem SignsF6N288 : Done (1) corner6 288 32 :=
  (Done.join (Done.join (Done.join SignsF6N288L288 SignsF6N288L292) (Done.join SignsF6N288L296 SignsF6N288L300)) (Done.join (Done.join SignsF6N288L304 SignsF6N288L308) (Done.join SignsF6N288L312 SignsF6N288L316)))

#print axioms FivePairs.Reachable.SignsF6N288
end FivePairs.Reachable
