module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF2N384L384 : Done (-1) corner2 384 4 := ⟨by decide +kernel⟩
private theorem SignsF2N384L388 : Done (-1) corner2 388 4 := ⟨by decide +kernel⟩
private theorem SignsF2N384L392 : Done (-1) corner2 392 4 := ⟨by decide +kernel⟩
private theorem SignsF2N384L396 : Done (-1) corner2 396 4 := ⟨by decide +kernel⟩
private theorem SignsF2N384L400 : Done (-1) corner2 400 4 := ⟨by decide +kernel⟩
private theorem SignsF2N384L404 : Done (-1) corner2 404 4 := ⟨by decide +kernel⟩
private theorem SignsF2N384L408 : Done (-1) corner2 408 4 := ⟨by decide +kernel⟩
private theorem SignsF2N384L412 : Done (-1) corner2 412 4 := ⟨by decide +kernel⟩

theorem SignsF2N384 : Done (-1) corner2 384 32 :=
  (Done.join (Done.join (Done.join SignsF2N384L384 SignsF2N384L388) (Done.join SignsF2N384L392 SignsF2N384L396)) (Done.join (Done.join SignsF2N384L400 SignsF2N384L404) (Done.join SignsF2N384L408 SignsF2N384L412)))

#print axioms FivePairs.Reachable.SignsF2N384
end FivePairs.Reachable
