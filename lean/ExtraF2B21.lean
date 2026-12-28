module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B21X := ((Job.root corner2).follow [false, false, true, true, true, true, false, false])
private theorem pExtraF2B21X : Done test (-1) uExtraF2B21X := ⟨by decide +kernel⟩

theorem ExtraF2B21 : Done test (-1) ((Job.root corner2).follow [false, false, true, true, true, true, false, false]) := pExtraF2B21X
#print axioms FivePairs.ExtraFaces.ExtraF2B21

end FivePairs.ExtraFaces
