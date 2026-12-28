module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B67X := ((Job.root corner2).follow [true, false, true, true, false, true, true, false])
private def uExtraF2B67X0 := uExtraF2B67X.child false
private def uExtraF2B67X00 := uExtraF2B67X0.child false
private theorem pExtraF2B67X00 : Done test (-1) uExtraF2B67X00 := ⟨by decide +kernel⟩
private def uExtraF2B67X01 := uExtraF2B67X0.child true
private theorem pExtraF2B67X01 : Done test (-1) uExtraF2B67X01 := ⟨by decide +kernel⟩
private theorem pExtraF2B67X0 : Done test (-1) uExtraF2B67X0 :=
  Done.join (x := uExtraF2B67X0) (by decide +kernel) pExtraF2B67X00 pExtraF2B67X01
private def uExtraF2B67X1 := uExtraF2B67X.child true
private theorem pExtraF2B67X1 : Done test (-1) uExtraF2B67X1 := ⟨by decide +kernel⟩
private theorem pExtraF2B67X : Done test (-1) uExtraF2B67X :=
  Done.join (x := uExtraF2B67X) (by decide +kernel) pExtraF2B67X0 pExtraF2B67X1

theorem ExtraF2B67 : Done test (-1) ((Job.root corner2).follow [true, false, true, true, false, true, true, false]) := pExtraF2B67X
#print axioms FivePairs.ExtraFaces.ExtraF2B67

end FivePairs.ExtraFaces
