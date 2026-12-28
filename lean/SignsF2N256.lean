module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N256L256 : Done (-1) corner2 256 4 := ⟨by decide +kernel⟩
private theorem SignsF2N256L260 : Done (-1) corner2 260 4 := ⟨by decide +kernel⟩
private theorem SignsF2N256L264 : Done (-1) corner2 264 4 := ⟨by decide +kernel⟩
private theorem SignsF2N256L268 : Done (-1) corner2 268 4 := ⟨by decide +kernel⟩
private theorem SignsF2N256L272 : Done (-1) corner2 272 4 := ⟨by decide +kernel⟩
private theorem SignsF2N256L276 : Done (-1) corner2 276 4 := ⟨by decide +kernel⟩
private theorem SignsF2N256L280 : Done (-1) corner2 280 4 := ⟨by decide +kernel⟩
private theorem SignsF2N256L284 : Done (-1) corner2 284 4 := ⟨by decide +kernel⟩

theorem SignsF2N256 : Done (-1) corner2 256 32 :=
  (Done.join (Done.join (Done.join SignsF2N256L256 SignsF2N256L260) (Done.join SignsF2N256L264 SignsF2N256L268)) (Done.join (Done.join SignsF2N256L272 SignsF2N256L276) (Done.join SignsF2N256L280 SignsF2N256L284)))

#print axioms FivePairs.Reachable.SignsF2N256
end FivePairs.Reachable
