module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B5X := ((Job.root corner2).follow [false, false, true, false])
private theorem pExtraF2B5X : Done test (-1) uExtraF2B5X := ⟨by decide +kernel⟩

theorem ExtraF2B5 : Done test (-1) ((Job.root corner2).follow [false, false, true, false]) := pExtraF2B5X
#print axioms FivePairs.ExtraFaces.ExtraF2B5

end FivePairs.ExtraFaces
