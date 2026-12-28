module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B76X := ((Job.root corner2).follow [true, true, true, false])
private theorem pExtraF2B76X : Done test (-1) uExtraF2B76X := ⟨by decide +kernel⟩

theorem ExtraF2B76 : Done test (-1) ((Job.root corner2).follow [true, true, true, false]) := pExtraF2B76X
#print axioms FivePairs.ExtraFaces.ExtraF2B76

end FivePairs.ExtraFaces
