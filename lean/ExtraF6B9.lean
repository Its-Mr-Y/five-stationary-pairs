module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF6B9X := ((Job.root corner6).follow [true, false, true, false])
private theorem pExtraF6B9X : Done test 1 uExtraF6B9X := ⟨by decide +kernel⟩

theorem ExtraF6B9 : Done test 1 ((Job.root corner6).follow [true, false, true, false]) := pExtraF6B9X
#print axioms FivePairs.ExtraFaces.ExtraF6B9

end FivePairs.ExtraFaces
