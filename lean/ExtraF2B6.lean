module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B6X := ((Job.root corner2).follow [false, false, true, true, false, false, false, false])
private theorem pExtraF2B6X : Done test (-1) uExtraF2B6X := ⟨by decide +kernel⟩

theorem ExtraF2B6 : Done test (-1) ((Job.root corner2).follow [false, false, true, true, false, false, false, false]) := pExtraF2B6X
#print axioms FivePairs.ExtraFaces.ExtraF2B6

end FivePairs.ExtraFaces
