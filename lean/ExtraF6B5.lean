module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF6B5X := ((Job.root corner6).follow [false, true, true, false])
private theorem pExtraF6B5X : Done test 1 uExtraF6B5X := ⟨by decide +kernel⟩

theorem ExtraF6B5 : Done test 1 ((Job.root corner6).follow [false, true, true, false]) := pExtraF6B5X
#print axioms FivePairs.ExtraFaces.ExtraF6B5

end FivePairs.ExtraFaces
