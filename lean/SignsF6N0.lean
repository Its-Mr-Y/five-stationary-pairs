module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N0L0 : Done (1) corner6 0 4 := ⟨by decide +kernel⟩
private theorem SignsF6N0L4 : Done (1) corner6 4 4 := ⟨by decide +kernel⟩
private theorem SignsF6N0L8 : Done (1) corner6 8 4 := ⟨by decide +kernel⟩
private theorem SignsF6N0L12 : Done (1) corner6 12 4 := ⟨by decide +kernel⟩
private theorem SignsF6N0L16 : Done (1) corner6 16 4 := ⟨by decide +kernel⟩
private theorem SignsF6N0L20 : Done (1) corner6 20 4 := ⟨by decide +kernel⟩
private theorem SignsF6N0L24 : Done (1) corner6 24 4 := ⟨by decide +kernel⟩
private theorem SignsF6N0L28 : Done (1) corner6 28 4 := ⟨by decide +kernel⟩

theorem SignsF6N0 : Done (1) corner6 0 32 :=
  (Done.join (Done.join (Done.join SignsF6N0L0 SignsF6N0L4) (Done.join SignsF6N0L8 SignsF6N0L12)) (Done.join (Done.join SignsF6N0L16 SignsF6N0L20) (Done.join SignsF6N0L24 SignsF6N0L28)))

#print axioms FivePairs.Reachable.SignsF6N0
end FivePairs.Reachable
