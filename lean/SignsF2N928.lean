module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N928L928 : Done (-1) corner2 928 4 := ⟨by decide +kernel⟩
private theorem SignsF2N928L932 : Done (-1) corner2 932 4 := ⟨by decide +kernel⟩
private theorem SignsF2N928L936 : Done (-1) corner2 936 4 := ⟨by decide +kernel⟩
private theorem SignsF2N928L940 : Done (-1) corner2 940 4 := ⟨by decide +kernel⟩
private theorem SignsF2N928L944 : Done (-1) corner2 944 4 := ⟨by decide +kernel⟩
private theorem SignsF2N928L948 : Done (-1) corner2 948 4 := ⟨by decide +kernel⟩
private theorem SignsF2N928L952 : Done (-1) corner2 952 4 := ⟨by decide +kernel⟩
private theorem SignsF2N928L956 : Done (-1) corner2 956 4 := ⟨by decide +kernel⟩

theorem SignsF2N928 : Done (-1) corner2 928 32 :=
  (Done.join (Done.join (Done.join SignsF2N928L928 SignsF2N928L932) (Done.join SignsF2N928L936 SignsF2N928L940)) (Done.join (Done.join SignsF2N928L944 SignsF2N928L948) (Done.join SignsF2N928L952 SignsF2N928L956)))

#print axioms FivePairs.Reachable.SignsF2N928
end FivePairs.Reachable
