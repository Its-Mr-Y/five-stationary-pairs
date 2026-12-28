module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B31X := ((Job.root corner2).follow [false, true, false, false])
private theorem pExtraF2B31X : Done test (-1) uExtraF2B31X := ⟨by decide +kernel⟩

theorem ExtraF2B31 : Done test (-1) ((Job.root corner2).follow [false, true, false, false]) := pExtraF2B31X
#print axioms FivePairs.ExtraFaces.ExtraF2B31

end FivePairs.ExtraFaces
