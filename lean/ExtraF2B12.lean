module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B12X := ((Job.root corner2).follow [false, false, true, true, true, false, false, false])
private theorem pExtraF2B12X : Done test (-1) uExtraF2B12X := ⟨by decide +kernel⟩

theorem ExtraF2B12 : Done test (-1) ((Job.root corner2).follow [false, false, true, true, true, false, false, false]) := pExtraF2B12X
#print axioms FivePairs.ExtraFaces.ExtraF2B12

end FivePairs.ExtraFaces
