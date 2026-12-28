module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N1248L1248 : Done (-1) corner2 1248 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1248L1252 : Done (-1) corner2 1252 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1248L1256 : Done (-1) corner2 1256 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1248L1260 : Done (-1) corner2 1260 4 := ⟨by decide +kernel⟩
private theorem SignsF2N1248L1264 : Done (-1) corner2 1264 2 := ⟨by decide +kernel⟩

theorem SignsF2N1248 : Done (-1) corner2 1248 18 :=
  (Done.join (Done.join SignsF2N1248L1248 SignsF2N1248L1252) (Done.join SignsF2N1248L1256 (Done.join SignsF2N1248L1260 SignsF2N1248L1264)))

#print axioms FivePairs.Reachable.SignsF2N1248
end FivePairs.Reachable
