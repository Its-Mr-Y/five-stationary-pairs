module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N96L96 : Done (1) corner6 96 4 := ⟨by decide +kernel⟩
private theorem SignsF6N96L100 : Done (1) corner6 100 4 := ⟨by decide +kernel⟩
private theorem SignsF6N96L104 : Done (1) corner6 104 4 := ⟨by decide +kernel⟩
private theorem SignsF6N96L108 : Done (1) corner6 108 4 := ⟨by decide +kernel⟩
private theorem SignsF6N96L112 : Done (1) corner6 112 4 := ⟨by decide +kernel⟩
private theorem SignsF6N96L116 : Done (1) corner6 116 4 := ⟨by decide +kernel⟩
private theorem SignsF6N96L120 : Done (1) corner6 120 4 := ⟨by decide +kernel⟩
private theorem SignsF6N96L124 : Done (1) corner6 124 4 := ⟨by decide +kernel⟩

theorem SignsF6N96 : Done (1) corner6 96 32 :=
  (Done.join (Done.join (Done.join SignsF6N96L96 SignsF6N96L100) (Done.join SignsF6N96L104 SignsF6N96L108)) (Done.join (Done.join SignsF6N96L112 SignsF6N96L116) (Done.join SignsF6N96L120 SignsF6N96L124)))

#print axioms FivePairs.Reachable.SignsF6N96
end FivePairs.Reachable
