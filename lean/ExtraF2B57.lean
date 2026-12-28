module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B57X := ((Job.root corner2).follow [true, false, true, false])
private theorem pExtraF2B57X : Done test (-1) uExtraF2B57X := ⟨by decide +kernel⟩

theorem ExtraF2B57 : Done test (-1) ((Job.root corner2).follow [true, false, true, false]) := pExtraF2B57X
#print axioms FivePairs.ExtraFaces.ExtraF2B57

end FivePairs.ExtraFaces
