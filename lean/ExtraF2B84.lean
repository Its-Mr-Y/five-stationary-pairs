module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B84X := ((Job.root corner2).follow [true, true, true, true, false, true, true, false])
private def uExtraF2B84X0 := uExtraF2B84X.child false
private def uExtraF2B84X00 := uExtraF2B84X0.child false
private theorem pExtraF2B84X00 : Done test (-1) uExtraF2B84X00 := ⟨by decide +kernel⟩
private def uExtraF2B84X01 := uExtraF2B84X0.child true
private theorem pExtraF2B84X01 : Done test (-1) uExtraF2B84X01 := ⟨by decide +kernel⟩
private theorem pExtraF2B84X0 : Done test (-1) uExtraF2B84X0 :=
  Done.join (x := uExtraF2B84X0) (by decide +kernel) pExtraF2B84X00 pExtraF2B84X01
private def uExtraF2B84X1 := uExtraF2B84X.child true
private theorem pExtraF2B84X1 : Done test (-1) uExtraF2B84X1 := ⟨by decide +kernel⟩
private theorem pExtraF2B84X : Done test (-1) uExtraF2B84X :=
  Done.join (x := uExtraF2B84X) (by decide +kernel) pExtraF2B84X0 pExtraF2B84X1

theorem ExtraF2B84 : Done test (-1) ((Job.root corner2).follow [true, true, true, true, false, true, true, false]) := pExtraF2B84X
#print axioms FivePairs.ExtraFaces.ExtraF2B84

end FivePairs.ExtraFaces
