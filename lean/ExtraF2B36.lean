module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B36X := ((Job.root corner2).follow [false, true, true, false])
private theorem pExtraF2B36X : Done test (-1) uExtraF2B36X := ⟨by decide +kernel⟩

theorem ExtraF2B36 : Done test (-1) ((Job.root corner2).follow [false, true, true, false]) := pExtraF2B36X
#print axioms FivePairs.ExtraFaces.ExtraF2B36

end FivePairs.ExtraFaces
