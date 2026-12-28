module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N96L96 : Done (-1) corner2 96 4 := ⟨by decide +kernel⟩
private theorem SignsF2N96L100 : Done (-1) corner2 100 4 := ⟨by decide +kernel⟩
private theorem SignsF2N96L104 : Done (-1) corner2 104 4 := ⟨by decide +kernel⟩
private theorem SignsF2N96L108 : Done (-1) corner2 108 4 := ⟨by decide +kernel⟩
private theorem SignsF2N96L112 : Done (-1) corner2 112 4 := ⟨by decide +kernel⟩
private theorem SignsF2N96L116 : Done (-1) corner2 116 4 := ⟨by decide +kernel⟩
private theorem SignsF2N96L120 : Done (-1) corner2 120 4 := ⟨by decide +kernel⟩
private theorem SignsF2N96L124 : Done (-1) corner2 124 4 := ⟨by decide +kernel⟩

theorem SignsF2N96 : Done (-1) corner2 96 32 :=
  (Done.join (Done.join (Done.join SignsF2N96L96 SignsF2N96L100) (Done.join SignsF2N96L104 SignsF2N96L108)) (Done.join (Done.join SignsF2N96L112 SignsF2N96L116) (Done.join SignsF2N96L120 SignsF2N96L124)))

#print axioms FivePairs.Reachable.SignsF2N96
end FivePairs.Reachable
