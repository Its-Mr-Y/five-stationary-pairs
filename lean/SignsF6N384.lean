module

public import Reachable

@[expose] public section
namespace FivePairs.Reachable
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem SignsF6N384L384 : Done (1) corner6 384 4 := ⟨by decide +kernel⟩
private theorem SignsF6N384L388 : Done (1) corner6 388 4 := ⟨by decide +kernel⟩
private theorem SignsF6N384L392 : Done (1) corner6 392 4 := ⟨by decide +kernel⟩
private theorem SignsF6N384L396 : Done (1) corner6 396 4 := ⟨by decide +kernel⟩
private theorem SignsF6N384L400 : Done (1) corner6 400 4 := ⟨by decide +kernel⟩
private theorem SignsF6N384L404 : Done (1) corner6 404 4 := ⟨by decide +kernel⟩
private theorem SignsF6N384L408 : Done (1) corner6 408 4 := ⟨by decide +kernel⟩
private theorem SignsF6N384L412 : Done (1) corner6 412 4 := ⟨by decide +kernel⟩

theorem SignsF6N384 : Done (1) corner6 384 32 :=
  (Done.join (Done.join (Done.join SignsF6N384L384 SignsF6N384L388) (Done.join SignsF6N384L392 SignsF6N384L396)) (Done.join (Done.join SignsF6N384L400 SignsF6N384L404) (Done.join SignsF6N384L408 SignsF6N384L412)))

#print axioms FivePairs.Reachable.SignsF6N384
end FivePairs.Reachable
