module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B61X := ((Job.root corner2).follow [true, false, true, true, false, false, true, false])
private def uExtraF2B61X0 := uExtraF2B61X.child false
private def uExtraF2B61X00 := uExtraF2B61X0.child false
private theorem pExtraF2B61X00 : Done test (-1) uExtraF2B61X00 := ⟨by decide +kernel⟩
private def uExtraF2B61X01 := uExtraF2B61X0.child true
private def uExtraF2B61X010 := uExtraF2B61X01.child false
private theorem pExtraF2B61X010 : Done test (-1) uExtraF2B61X010 := ⟨by decide +kernel⟩
private def uExtraF2B61X011 := uExtraF2B61X01.child true
private def uExtraF2B61X0110 := uExtraF2B61X011.child false
private theorem pExtraF2B61X0110 : Done test (-1) uExtraF2B61X0110 := ⟨by decide +kernel⟩
private def uExtraF2B61X0111 := uExtraF2B61X011.child true
private def uExtraF2B61X01110 := uExtraF2B61X0111.child false
private theorem pExtraF2B61X01110 : Done test (-1) uExtraF2B61X01110 := ⟨by decide +kernel⟩
private def uExtraF2B61X01111 := uExtraF2B61X0111.child true
private theorem pExtraF2B61X01111 : Done test (-1) uExtraF2B61X01111 := ⟨by decide +kernel⟩
private theorem pExtraF2B61X0111 : Done test (-1) uExtraF2B61X0111 :=
  Done.join (x := uExtraF2B61X0111) (by decide +kernel) pExtraF2B61X01110 pExtraF2B61X01111
private theorem pExtraF2B61X011 : Done test (-1) uExtraF2B61X011 :=
  Done.join (x := uExtraF2B61X011) (by decide +kernel) pExtraF2B61X0110 pExtraF2B61X0111
private theorem pExtraF2B61X01 : Done test (-1) uExtraF2B61X01 :=
  Done.join (x := uExtraF2B61X01) (by decide +kernel) pExtraF2B61X010 pExtraF2B61X011
private theorem pExtraF2B61X0 : Done test (-1) uExtraF2B61X0 :=
  Done.join (x := uExtraF2B61X0) (by decide +kernel) pExtraF2B61X00 pExtraF2B61X01
private def uExtraF2B61X1 := uExtraF2B61X.child true
private theorem pExtraF2B61X1 : Done test (-1) uExtraF2B61X1 := ⟨by decide +kernel⟩
private theorem pExtraF2B61X : Done test (-1) uExtraF2B61X :=
  Done.join (x := uExtraF2B61X) (by decide +kernel) pExtraF2B61X0 pExtraF2B61X1

theorem ExtraF2B61 : Done test (-1) ((Job.root corner2).follow [true, false, true, true, false, false, true, false]) := pExtraF2B61X
#print axioms FivePairs.ExtraFaces.ExtraF2B61

end FivePairs.ExtraFaces
