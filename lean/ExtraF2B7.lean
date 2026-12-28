module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B7X := ((Job.root corner2).follow [false, false, true, true, false, false, false, true, false])
private def uExtraF2B7X0 := uExtraF2B7X.child false
private def uExtraF2B7X00 := uExtraF2B7X0.child false
private def uExtraF2B7X000 := uExtraF2B7X00.child false
private theorem pExtraF2B7X000 : Done test (-1) uExtraF2B7X000 := ⟨by decide +kernel⟩
private def uExtraF2B7X001 := uExtraF2B7X00.child true
private def uExtraF2B7X0010 := uExtraF2B7X001.child false
private theorem pExtraF2B7X0010 : Done test (-1) uExtraF2B7X0010 := ⟨by decide +kernel⟩
private def uExtraF2B7X0011 := uExtraF2B7X001.child true
private def uExtraF2B7X00110 := uExtraF2B7X0011.child false
private theorem pExtraF2B7X00110 : Done test (-1) uExtraF2B7X00110 := ⟨by decide +kernel⟩
private def uExtraF2B7X00111 := uExtraF2B7X0011.child true
private theorem pExtraF2B7X00111 : Done test (-1) uExtraF2B7X00111 := ⟨by decide +kernel⟩
private theorem pExtraF2B7X0011 : Done test (-1) uExtraF2B7X0011 :=
  Done.join (x := uExtraF2B7X0011) (by decide +kernel) pExtraF2B7X00110 pExtraF2B7X00111
private theorem pExtraF2B7X001 : Done test (-1) uExtraF2B7X001 :=
  Done.join (x := uExtraF2B7X001) (by decide +kernel) pExtraF2B7X0010 pExtraF2B7X0011
private theorem pExtraF2B7X00 : Done test (-1) uExtraF2B7X00 :=
  Done.join (x := uExtraF2B7X00) (by decide +kernel) pExtraF2B7X000 pExtraF2B7X001
private def uExtraF2B7X01 := uExtraF2B7X0.child true
private def uExtraF2B7X010 := uExtraF2B7X01.child false
private theorem pExtraF2B7X010 : Done test (-1) uExtraF2B7X010 := ⟨by decide +kernel⟩
private def uExtraF2B7X011 := uExtraF2B7X01.child true
private def uExtraF2B7X0110 := uExtraF2B7X011.child false
private theorem pExtraF2B7X0110 : Done test (-1) uExtraF2B7X0110 := ⟨by decide +kernel⟩
private def uExtraF2B7X0111 := uExtraF2B7X011.child true
private def uExtraF2B7X01110 := uExtraF2B7X0111.child false
private theorem pExtraF2B7X01110 : Done test (-1) uExtraF2B7X01110 := ⟨by decide +kernel⟩
private def uExtraF2B7X01111 := uExtraF2B7X0111.child true
private theorem pExtraF2B7X01111 : Done test (-1) uExtraF2B7X01111 := ⟨by decide +kernel⟩
private theorem pExtraF2B7X0111 : Done test (-1) uExtraF2B7X0111 :=
  Done.join (x := uExtraF2B7X0111) (by decide +kernel) pExtraF2B7X01110 pExtraF2B7X01111
private theorem pExtraF2B7X011 : Done test (-1) uExtraF2B7X011 :=
  Done.join (x := uExtraF2B7X011) (by decide +kernel) pExtraF2B7X0110 pExtraF2B7X0111
private theorem pExtraF2B7X01 : Done test (-1) uExtraF2B7X01 :=
  Done.join (x := uExtraF2B7X01) (by decide +kernel) pExtraF2B7X010 pExtraF2B7X011
private theorem pExtraF2B7X0 : Done test (-1) uExtraF2B7X0 :=
  Done.join (x := uExtraF2B7X0) (by decide +kernel) pExtraF2B7X00 pExtraF2B7X01
private def uExtraF2B7X1 := uExtraF2B7X.child true
private def uExtraF2B7X10 := uExtraF2B7X1.child false
private def uExtraF2B7X100 := uExtraF2B7X10.child false
private theorem pExtraF2B7X100 : Done test (-1) uExtraF2B7X100 := ⟨by decide +kernel⟩
private def uExtraF2B7X101 := uExtraF2B7X10.child true
private def uExtraF2B7X1010 := uExtraF2B7X101.child false
private theorem pExtraF2B7X1010 : Done test (-1) uExtraF2B7X1010 := ⟨by decide +kernel⟩
private def uExtraF2B7X1011 := uExtraF2B7X101.child true
private def uExtraF2B7X10110 := uExtraF2B7X1011.child false
private theorem pExtraF2B7X10110 : Done test (-1) uExtraF2B7X10110 := ⟨by decide +kernel⟩
private def uExtraF2B7X10111 := uExtraF2B7X1011.child true
private theorem pExtraF2B7X10111 : Done test (-1) uExtraF2B7X10111 := ⟨by decide +kernel⟩
private theorem pExtraF2B7X1011 : Done test (-1) uExtraF2B7X1011 :=
  Done.join (x := uExtraF2B7X1011) (by decide +kernel) pExtraF2B7X10110 pExtraF2B7X10111
private theorem pExtraF2B7X101 : Done test (-1) uExtraF2B7X101 :=
  Done.join (x := uExtraF2B7X101) (by decide +kernel) pExtraF2B7X1010 pExtraF2B7X1011
private theorem pExtraF2B7X10 : Done test (-1) uExtraF2B7X10 :=
  Done.join (x := uExtraF2B7X10) (by decide +kernel) pExtraF2B7X100 pExtraF2B7X101
private def uExtraF2B7X11 := uExtraF2B7X1.child true
private def uExtraF2B7X110 := uExtraF2B7X11.child false
private theorem pExtraF2B7X110 : Done test (-1) uExtraF2B7X110 := ⟨by decide +kernel⟩
private def uExtraF2B7X111 := uExtraF2B7X11.child true
private def uExtraF2B7X1110 := uExtraF2B7X111.child false
private theorem pExtraF2B7X1110 : Done test (-1) uExtraF2B7X1110 := ⟨by decide +kernel⟩
private def uExtraF2B7X1111 := uExtraF2B7X111.child true
private theorem pExtraF2B7X1111 : Done test (-1) uExtraF2B7X1111 := ⟨by decide +kernel⟩
private theorem pExtraF2B7X111 : Done test (-1) uExtraF2B7X111 :=
  Done.join (x := uExtraF2B7X111) (by decide +kernel) pExtraF2B7X1110 pExtraF2B7X1111
private theorem pExtraF2B7X11 : Done test (-1) uExtraF2B7X11 :=
  Done.join (x := uExtraF2B7X11) (by decide +kernel) pExtraF2B7X110 pExtraF2B7X111
private theorem pExtraF2B7X1 : Done test (-1) uExtraF2B7X1 :=
  Done.join (x := uExtraF2B7X1) (by decide +kernel) pExtraF2B7X10 pExtraF2B7X11
private theorem pExtraF2B7X : Done test (-1) uExtraF2B7X :=
  Done.join (x := uExtraF2B7X) (by decide +kernel) pExtraF2B7X0 pExtraF2B7X1

theorem ExtraF2B7 : Done test (-1) ((Job.root corner2).follow [false, false, true, true, false, false, false, true, false]) := pExtraF2B7X
#print axioms FivePairs.ExtraFaces.ExtraF2B7

end FivePairs.ExtraFaces
