module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B78X := ((Job.root corner2).follow [true, true, true, true, false, false, true, false])
private def uExtraF2B78X0 := uExtraF2B78X.child false
private def uExtraF2B78X00 := uExtraF2B78X0.child false
private theorem pExtraF2B78X00 : Done test (-1) uExtraF2B78X00 := ⟨by decide +kernel⟩
private def uExtraF2B78X01 := uExtraF2B78X0.child true
private theorem pExtraF2B78X01 : Done test (-1) uExtraF2B78X01 := ⟨by decide +kernel⟩
private theorem pExtraF2B78X0 : Done test (-1) uExtraF2B78X0 :=
  Done.join (x := uExtraF2B78X0) (by decide +kernel) pExtraF2B78X00 pExtraF2B78X01
private def uExtraF2B78X1 := uExtraF2B78X.child true
private theorem pExtraF2B78X1 : Done test (-1) uExtraF2B78X1 := ⟨by decide +kernel⟩
private theorem pExtraF2B78X : Done test (-1) uExtraF2B78X :=
  Done.join (x := uExtraF2B78X) (by decide +kernel) pExtraF2B78X0 pExtraF2B78X1

theorem ExtraF2B78 : Done test (-1) ((Job.root corner2).follow [true, true, true, true, false, false, true, false]) := pExtraF2B78X
#print axioms FivePairs.ExtraFaces.ExtraF2B78

end FivePairs.ExtraFaces
