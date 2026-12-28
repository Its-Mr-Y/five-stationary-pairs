module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B58X := ((Job.root corner2).follow [true, false, true, true, false, false, false, false])
private theorem pExtraF2B58X : Done test (-1) uExtraF2B58X := ⟨by decide +kernel⟩

theorem ExtraF2B58 : Done test (-1) ((Job.root corner2).follow [true, false, true, true, false, false, false, false]) := pExtraF2B58X
#print axioms FivePairs.ExtraFaces.ExtraF2B58

end FivePairs.ExtraFaces
