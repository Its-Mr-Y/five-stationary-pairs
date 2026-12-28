module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N256L256 : Done (1) corner6 256 4 := ⟨by decide +kernel⟩
private theorem SignsF6N256L260 : Done (1) corner6 260 4 := ⟨by decide +kernel⟩
private theorem SignsF6N256L264 : Done (1) corner6 264 4 := ⟨by decide +kernel⟩
private theorem SignsF6N256L268 : Done (1) corner6 268 4 := ⟨by decide +kernel⟩
private theorem SignsF6N256L272 : Done (1) corner6 272 4 := ⟨by decide +kernel⟩
private theorem SignsF6N256L276 : Done (1) corner6 276 4 := ⟨by decide +kernel⟩
private theorem SignsF6N256L280 : Done (1) corner6 280 4 := ⟨by decide +kernel⟩
private theorem SignsF6N256L284 : Done (1) corner6 284 4 := ⟨by decide +kernel⟩

theorem SignsF6N256 : Done (1) corner6 256 32 :=
  (Done.join (Done.join (Done.join SignsF6N256L256 SignsF6N256L260) (Done.join SignsF6N256L264 SignsF6N256L268)) (Done.join (Done.join SignsF6N256L272 SignsF6N256L276) (Done.join SignsF6N256L280 SignsF6N256L284)))

#print axioms FivePairs.Reachable.SignsF6N256
end FivePairs.Reachable
