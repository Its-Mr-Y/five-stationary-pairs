module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N864L864 : Done (-1) corner2 864 4 := ⟨by decide +kernel⟩
private theorem SignsF2N864L868 : Done (-1) corner2 868 4 := ⟨by decide +kernel⟩
private theorem SignsF2N864L872 : Done (-1) corner2 872 4 := ⟨by decide +kernel⟩
private theorem SignsF2N864L876 : Done (-1) corner2 876 4 := ⟨by decide +kernel⟩
private theorem SignsF2N864L880 : Done (-1) corner2 880 4 := ⟨by decide +kernel⟩
private theorem SignsF2N864L884 : Done (-1) corner2 884 4 := ⟨by decide +kernel⟩
private theorem SignsF2N864L888 : Done (-1) corner2 888 4 := ⟨by decide +kernel⟩
private theorem SignsF2N864L892 : Done (-1) corner2 892 4 := ⟨by decide +kernel⟩

theorem SignsF2N864 : Done (-1) corner2 864 32 :=
  (Done.join (Done.join (Done.join SignsF2N864L864 SignsF2N864L868) (Done.join SignsF2N864L872 SignsF2N864L876)) (Done.join (Done.join SignsF2N864L880 SignsF2N864L884) (Done.join SignsF2N864L888 SignsF2N864L892)))

#print axioms FivePairs.Reachable.SignsF2N864
end FivePairs.Reachable
