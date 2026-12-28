module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF6B1X := ((Job.root corner6).follow [false, false, true, false])
private theorem pExtraF6B1X : Done test 1 uExtraF6B1X := ⟨by decide +kernel⟩

theorem ExtraF6B1 : Done test 1 ((Job.root corner6).follow [false, false, true, false]) := pExtraF6B1X
#print axioms FivePairs.ExtraFaces.ExtraF6B1

end FivePairs.ExtraFaces
