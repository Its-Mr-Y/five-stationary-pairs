module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF6B13X := ((Job.root corner6).follow [true, true, true, false])
private theorem pExtraF6B13X : Done test 1 uExtraF6B13X := ⟨by decide +kernel⟩

theorem ExtraF6B13 : Done test 1 ((Job.root corner6).follow [true, true, true, false]) := pExtraF6B13X
#print axioms FivePairs.ExtraFaces.ExtraF6B13

end FivePairs.ExtraFaces
