module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N352L352 : Done (1) corner6 352 4 := ⟨by decide +kernel⟩
private theorem SignsF6N352L356 : Done (1) corner6 356 4 := ⟨by decide +kernel⟩
private theorem SignsF6N352L360 : Done (1) corner6 360 4 := ⟨by decide +kernel⟩
private theorem SignsF6N352L364 : Done (1) corner6 364 4 := ⟨by decide +kernel⟩
private theorem SignsF6N352L368 : Done (1) corner6 368 4 := ⟨by decide +kernel⟩
private theorem SignsF6N352L372 : Done (1) corner6 372 4 := ⟨by decide +kernel⟩
private theorem SignsF6N352L376 : Done (1) corner6 376 4 := ⟨by decide +kernel⟩
private theorem SignsF6N352L380 : Done (1) corner6 380 4 := ⟨by decide +kernel⟩

theorem SignsF6N352 : Done (1) corner6 352 32 :=
  (Done.join (Done.join (Done.join SignsF6N352L352 SignsF6N352L356) (Done.join SignsF6N352L360 SignsF6N352L364)) (Done.join (Done.join SignsF6N352L368 SignsF6N352L372) (Done.join SignsF6N352L376 SignsF6N352L380)))

#print axioms FivePairs.Reachable.SignsF6N352
end FivePairs.Reachable
