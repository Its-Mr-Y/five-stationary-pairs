module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N896L896 : Done (-1) corner2 896 4 := ⟨by decide +kernel⟩
private theorem SignsF2N896L900 : Done (-1) corner2 900 4 := ⟨by decide +kernel⟩
private theorem SignsF2N896L904 : Done (-1) corner2 904 4 := ⟨by decide +kernel⟩
private theorem SignsF2N896L908 : Done (-1) corner2 908 4 := ⟨by decide +kernel⟩
private theorem SignsF2N896L912 : Done (-1) corner2 912 4 := ⟨by decide +kernel⟩
private theorem SignsF2N896L916 : Done (-1) corner2 916 4 := ⟨by decide +kernel⟩
private theorem SignsF2N896L920 : Done (-1) corner2 920 4 := ⟨by decide +kernel⟩
private theorem SignsF2N896L924 : Done (-1) corner2 924 4 := ⟨by decide +kernel⟩

theorem SignsF2N896 : Done (-1) corner2 896 32 :=
  (Done.join (Done.join (Done.join SignsF2N896L896 SignsF2N896L900) (Done.join SignsF2N896L904 SignsF2N896L908)) (Done.join (Done.join SignsF2N896L912 SignsF2N896L916) (Done.join SignsF2N896L920 SignsF2N896L924)))

#print axioms FivePairs.Reachable.SignsF2N896
end FivePairs.Reachable
