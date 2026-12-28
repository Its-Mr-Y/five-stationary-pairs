module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B0X := ((Job.root corner2).follow [false, false, false, false])
private theorem pExtraF2B0X : Done test (-1) uExtraF2B0X := ⟨by decide +kernel⟩

theorem ExtraF2B0 : Done test (-1) ((Job.root corner2).follow [false, false, false, false]) := pExtraF2B0X
#print axioms FivePairs.ExtraFaces.ExtraF2B0

end FivePairs.ExtraFaces
