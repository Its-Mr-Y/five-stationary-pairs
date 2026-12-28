module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B64X := ((Job.root corner2).follow [true, false, true, true, false, true, false, false])
private theorem pExtraF2B64X : Done test (-1) uExtraF2B64X := ⟨by decide +kernel⟩

theorem ExtraF2B64 : Done test (-1) ((Job.root corner2).follow [true, false, true, true, false, true, false, false]) := pExtraF2B64X
#print axioms FivePairs.ExtraFaces.ExtraF2B64

end FivePairs.ExtraFaces
