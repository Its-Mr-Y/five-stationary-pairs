module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N32L32 : Done (1) corner6 32 4 := ⟨by decide +kernel⟩
private theorem SignsF6N32L36 : Done (1) corner6 36 4 := ⟨by decide +kernel⟩
private theorem SignsF6N32L40 : Done (1) corner6 40 4 := ⟨by decide +kernel⟩
private theorem SignsF6N32L44 : Done (1) corner6 44 4 := ⟨by decide +kernel⟩
private theorem SignsF6N32L48 : Done (1) corner6 48 4 := ⟨by decide +kernel⟩
private theorem SignsF6N32L52 : Done (1) corner6 52 4 := ⟨by decide +kernel⟩
private theorem SignsF6N32L56 : Done (1) corner6 56 4 := ⟨by decide +kernel⟩
private theorem SignsF6N32L60 : Done (1) corner6 60 4 := ⟨by decide +kernel⟩

theorem SignsF6N32 : Done (1) corner6 32 32 :=
  (Done.join (Done.join (Done.join SignsF6N32L32 SignsF6N32L36) (Done.join SignsF6N32L40 SignsF6N32L44)) (Done.join (Done.join SignsF6N32L48 SignsF6N32L52) (Done.join SignsF6N32L56 SignsF6N32L60)))

#print axioms FivePairs.Reachable.SignsF6N32
end FivePairs.Reachable
