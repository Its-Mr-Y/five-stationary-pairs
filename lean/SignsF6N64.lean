module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N64L64 : Done (1) corner6 64 4 := ⟨by decide +kernel⟩
private theorem SignsF6N64L68 : Done (1) corner6 68 4 := ⟨by decide +kernel⟩
private theorem SignsF6N64L72 : Done (1) corner6 72 4 := ⟨by decide +kernel⟩
private theorem SignsF6N64L76 : Done (1) corner6 76 4 := ⟨by decide +kernel⟩
private theorem SignsF6N64L80 : Done (1) corner6 80 4 := ⟨by decide +kernel⟩
private theorem SignsF6N64L84 : Done (1) corner6 84 4 := ⟨by decide +kernel⟩
private theorem SignsF6N64L88 : Done (1) corner6 88 4 := ⟨by decide +kernel⟩
private theorem SignsF6N64L92 : Done (1) corner6 92 4 := ⟨by decide +kernel⟩

theorem SignsF6N64 : Done (1) corner6 64 32 :=
  (Done.join (Done.join (Done.join SignsF6N64L64 SignsF6N64L68) (Done.join SignsF6N64L72 SignsF6N64L76)) (Done.join (Done.join SignsF6N64L80 SignsF6N64L84) (Done.join SignsF6N64L88 SignsF6N64L92)))

#print axioms FivePairs.Reachable.SignsF6N64
end FivePairs.Reachable
