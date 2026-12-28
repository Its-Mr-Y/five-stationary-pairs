module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N64L64 : Done (-1) corner2 64 4 := ⟨by decide +kernel⟩
private theorem SignsF2N64L68 : Done (-1) corner2 68 4 := ⟨by decide +kernel⟩
private theorem SignsF2N64L72 : Done (-1) corner2 72 4 := ⟨by decide +kernel⟩
private theorem SignsF2N64L76 : Done (-1) corner2 76 4 := ⟨by decide +kernel⟩
private theorem SignsF2N64L80 : Done (-1) corner2 80 4 := ⟨by decide +kernel⟩
private theorem SignsF2N64L84 : Done (-1) corner2 84 4 := ⟨by decide +kernel⟩
private theorem SignsF2N64L88 : Done (-1) corner2 88 4 := ⟨by decide +kernel⟩
private theorem SignsF2N64L92 : Done (-1) corner2 92 4 := ⟨by decide +kernel⟩

theorem SignsF2N64 : Done (-1) corner2 64 32 :=
  (Done.join (Done.join (Done.join SignsF2N64L64 SignsF2N64L68) (Done.join SignsF2N64L72 SignsF2N64L76)) (Done.join (Done.join SignsF2N64L80 SignsF2N64L84) (Done.join SignsF2N64L88 SignsF2N64L92)))

#print axioms FivePairs.Reachable.SignsF2N64
end FivePairs.Reachable
