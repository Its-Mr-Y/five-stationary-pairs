module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N1024L1024 : Done (-1) corner2 1024 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1024L1028 : Done (-1) corner2 1028 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1024L1032 : Done (-1) corner2 1032 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1024L1036 : Done (-1) corner2 1036 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1024L1040 : Done (-1) corner2 1040 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1024L1044 : Done (-1) corner2 1044 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1024L1048 : Done (-1) corner2 1048 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1024L1052 : Done (-1) corner2 1052 4 := ⟨by decide +kernel⟩

theorem SignsF2N1024 : Done (-1) corner2 1024 32 :=
  (Done.join (Done.join (Done.join SignsF2N1024L1024 SignsF2N1024L1028) (Done.join SignsF2N1024L1032 SignsF2N1024L1036)) (Done.join (Done.join SignsF2N1024L1040 SignsF2N1024L1044) (Done.join SignsF2N1024L1048 SignsF2N1024L1052)))

#print axioms FivePairs.Reachable.SignsF2N1024
end FivePairs.Reachable
