module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N960L960 : Done (-1) corner2 960 4 := ⟨by decide +kernel⟩
private theorem SignsF2N960L964 : Done (-1) corner2 964 4 := ⟨by decide +kernel⟩
private theorem SignsF2N960L968 : Done (-1) corner2 968 4 := ⟨by decide +kernel⟩
private theorem SignsF2N960L972 : Done (-1) corner2 972 4 := ⟨by decide +kernel⟩
private theorem SignsF2N960L976 : Done (-1) corner2 976 4 := ⟨by decide +kernel⟩
private theorem SignsF2N960L980 : Done (-1) corner2 980 4 := ⟨by decide +kernel⟩
private theorem SignsF2N960L984 : Done (-1) corner2 984 4 := ⟨by decide +kernel⟩
private theorem SignsF2N960L988 : Done (-1) corner2 988 4 := ⟨by decide +kernel⟩

theorem SignsF2N960 : Done (-1) corner2 960 32 :=
  (Done.join (Done.join (Done.join SignsF2N960L960 SignsF2N960L964) (Done.join SignsF2N960L968 SignsF2N960L972)) (Done.join (Done.join SignsF2N960L976 SignsF2N960L980) (Done.join SignsF2N960L984 SignsF2N960L988)))

#print axioms FivePairs.Reachable.SignsF2N960
end FivePairs.Reachable
