module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B49X := ((Job.root corner2).follow [false, true, true, true, true, true, false, false])
private def uExtraF2B49X0 := uExtraF2B49X.child false
private theorem pExtraF2B49X0 : Done test (-1) uExtraF2B49X0 := ⟨by decide +kernel⟩
private def uExtraF2B49X1 := uExtraF2B49X.child true
private theorem pExtraF2B49X1 : Done test (-1) uExtraF2B49X1 := ⟨by decide +kernel⟩
private theorem pExtraF2B49X : Done test (-1) uExtraF2B49X :=
  Done.join (x := uExtraF2B49X) (by decide +kernel) pExtraF2B49X0 pExtraF2B49X1

theorem ExtraF2B49 : Done test (-1) ((Job.root corner2).follow [false, true, true, true, true, true, false, false]) := pExtraF2B49X
#print axioms FivePairs.ExtraFaces.ExtraF2B49

end FivePairs.ExtraFaces
