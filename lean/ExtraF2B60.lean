module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B60X := ((Job.root corner2).follow [true, false, true, true, false, false, false, true, true])
private def uExtraF2B60X0 := uExtraF2B60X.child false
private def uExtraF2B60X00 := uExtraF2B60X0.child false
private def uExtraF2B60X000 := uExtraF2B60X00.child false
private theorem pExtraF2B60X000 : Done test (-1) uExtraF2B60X000 := ⟨by decide +kernel⟩
private def uExtraF2B60X001 := uExtraF2B60X00.child true
private def uExtraF2B60X0010 := uExtraF2B60X001.child false
private def uExtraF2B60X00100 := uExtraF2B60X0010.child false
private theorem pExtraF2B60X00100 : Done test (-1) uExtraF2B60X00100 := ⟨by decide +kernel⟩
private def uExtraF2B60X00101 := uExtraF2B60X0010.child true
private theorem pExtraF2B60X00101 : Done test (-1) uExtraF2B60X00101 := ⟨by decide +kernel⟩
private theorem pExtraF2B60X0010 : Done test (-1) uExtraF2B60X0010 :=
  Done.join (x := uExtraF2B60X0010) (by decide +kernel) pExtraF2B60X00100 pExtraF2B60X00101
private def uExtraF2B60X0011 := uExtraF2B60X001.child true
private def uExtraF2B60X00110 := uExtraF2B60X0011.child false
private theorem pExtraF2B60X00110 : Done test (-1) uExtraF2B60X00110 := ⟨by decide +kernel⟩
private def uExtraF2B60X00111 := uExtraF2B60X0011.child true
private theorem pExtraF2B60X00111 : Done test (-1) uExtraF2B60X00111 := ⟨by decide +kernel⟩
private theorem pExtraF2B60X0011 : Done test (-1) uExtraF2B60X0011 :=
  Done.join (x := uExtraF2B60X0011) (by decide +kernel) pExtraF2B60X00110 pExtraF2B60X00111
private theorem pExtraF2B60X001 : Done test (-1) uExtraF2B60X001 :=
  Done.join (x := uExtraF2B60X001) (by decide +kernel) pExtraF2B60X0010 pExtraF2B60X0011
private theorem pExtraF2B60X00 : Done test (-1) uExtraF2B60X00 :=
  Done.join (x := uExtraF2B60X00) (by decide +kernel) pExtraF2B60X000 pExtraF2B60X001
private def uExtraF2B60X01 := uExtraF2B60X0.child true
private def uExtraF2B60X010 := uExtraF2B60X01.child false
private theorem pExtraF2B60X010 : Done test (-1) uExtraF2B60X010 := ⟨by decide +kernel⟩
private def uExtraF2B60X011 := uExtraF2B60X01.child true
private def uExtraF2B60X0110 := uExtraF2B60X011.child false
private def uExtraF2B60X01100 := uExtraF2B60X0110.child false
private def uExtraF2B60X011000 := uExtraF2B60X01100.child false
private theorem pExtraF2B60X011000 : Done test (-1) uExtraF2B60X011000 := ⟨by decide +kernel⟩
private def uExtraF2B60X011001 := uExtraF2B60X01100.child true
private theorem pExtraF2B60X011001 : Done test (-1) uExtraF2B60X011001 := ⟨by decide +kernel⟩
private theorem pExtraF2B60X01100 : Done test (-1) uExtraF2B60X01100 :=
  Done.join (x := uExtraF2B60X01100) (by decide +kernel) pExtraF2B60X011000 pExtraF2B60X011001
private def uExtraF2B60X01101 := uExtraF2B60X0110.child true
private theorem pExtraF2B60X01101 : Done test (-1) uExtraF2B60X01101 := ⟨by decide +kernel⟩
private theorem pExtraF2B60X0110 : Done test (-1) uExtraF2B60X0110 :=
  Done.join (x := uExtraF2B60X0110) (by decide +kernel) pExtraF2B60X01100 pExtraF2B60X01101
private def uExtraF2B60X0111 := uExtraF2B60X011.child true
private def uExtraF2B60X01110 := uExtraF2B60X0111.child false
private theorem pExtraF2B60X01110 : Done test (-1) uExtraF2B60X01110 := ⟨by decide +kernel⟩
private def uExtraF2B60X01111 := uExtraF2B60X0111.child true
private theorem pExtraF2B60X01111 : Done test (-1) uExtraF2B60X01111 := ⟨by decide +kernel⟩
private theorem pExtraF2B60X0111 : Done test (-1) uExtraF2B60X0111 :=
  Done.join (x := uExtraF2B60X0111) (by decide +kernel) pExtraF2B60X01110 pExtraF2B60X01111
private theorem pExtraF2B60X011 : Done test (-1) uExtraF2B60X011 :=
  Done.join (x := uExtraF2B60X011) (by decide +kernel) pExtraF2B60X0110 pExtraF2B60X0111
private theorem pExtraF2B60X01 : Done test (-1) uExtraF2B60X01 :=
  Done.join (x := uExtraF2B60X01) (by decide +kernel) pExtraF2B60X010 pExtraF2B60X011
private theorem pExtraF2B60X0 : Done test (-1) uExtraF2B60X0 :=
  Done.join (x := uExtraF2B60X0) (by decide +kernel) pExtraF2B60X00 pExtraF2B60X01
private def uExtraF2B60X1 := uExtraF2B60X.child true
private def uExtraF2B60X10 := uExtraF2B60X1.child false
private def uExtraF2B60X100 := uExtraF2B60X10.child false
private theorem pExtraF2B60X100 : Done test (-1) uExtraF2B60X100 := ⟨by decide +kernel⟩
private def uExtraF2B60X101 := uExtraF2B60X10.child true
private def uExtraF2B60X1010 := uExtraF2B60X101.child false
private def uExtraF2B60X10100 := uExtraF2B60X1010.child false
private theorem pExtraF2B60X10100 : Done test (-1) uExtraF2B60X10100 := ⟨by decide +kernel⟩
private def uExtraF2B60X10101 := uExtraF2B60X1010.child true
private theorem pExtraF2B60X10101 : Done test (-1) uExtraF2B60X10101 := ⟨by decide +kernel⟩
private theorem pExtraF2B60X1010 : Done test (-1) uExtraF2B60X1010 :=
  Done.join (x := uExtraF2B60X1010) (by decide +kernel) pExtraF2B60X10100 pExtraF2B60X10101
private def uExtraF2B60X1011 := uExtraF2B60X101.child true
private theorem pExtraF2B60X1011 : Done test (-1) uExtraF2B60X1011 := ⟨by decide +kernel⟩
private theorem pExtraF2B60X101 : Done test (-1) uExtraF2B60X101 :=
  Done.join (x := uExtraF2B60X101) (by decide +kernel) pExtraF2B60X1010 pExtraF2B60X1011
private theorem pExtraF2B60X10 : Done test (-1) uExtraF2B60X10 :=
  Done.join (x := uExtraF2B60X10) (by decide +kernel) pExtraF2B60X100 pExtraF2B60X101
private def uExtraF2B60X11 := uExtraF2B60X1.child true
private def uExtraF2B60X110 := uExtraF2B60X11.child false
private theorem pExtraF2B60X110 : Done test (-1) uExtraF2B60X110 := ⟨by decide +kernel⟩
private def uExtraF2B60X111 := uExtraF2B60X11.child true
private def uExtraF2B60X1110 := uExtraF2B60X111.child false
private def uExtraF2B60X11100 := uExtraF2B60X1110.child false
private theorem pExtraF2B60X11100 : Done test (-1) uExtraF2B60X11100 := ⟨by decide +kernel⟩
private def uExtraF2B60X11101 := uExtraF2B60X1110.child true
private theorem pExtraF2B60X11101 : Done test (-1) uExtraF2B60X11101 := ⟨by decide +kernel⟩
private theorem pExtraF2B60X1110 : Done test (-1) uExtraF2B60X1110 :=
  Done.join (x := uExtraF2B60X1110) (by decide +kernel) pExtraF2B60X11100 pExtraF2B60X11101
private def uExtraF2B60X1111 := uExtraF2B60X111.child true
private def uExtraF2B60X11110 := uExtraF2B60X1111.child false
private theorem pExtraF2B60X11110 : Done test (-1) uExtraF2B60X11110 := ⟨by decide +kernel⟩
private def uExtraF2B60X11111 := uExtraF2B60X1111.child true
private theorem pExtraF2B60X11111 : Done test (-1) uExtraF2B60X11111 := ⟨by decide +kernel⟩
private theorem pExtraF2B60X1111 : Done test (-1) uExtraF2B60X1111 :=
  Done.join (x := uExtraF2B60X1111) (by decide +kernel) pExtraF2B60X11110 pExtraF2B60X11111
private theorem pExtraF2B60X111 : Done test (-1) uExtraF2B60X111 :=
  Done.join (x := uExtraF2B60X111) (by decide +kernel) pExtraF2B60X1110 pExtraF2B60X1111
private theorem pExtraF2B60X11 : Done test (-1) uExtraF2B60X11 :=
  Done.join (x := uExtraF2B60X11) (by decide +kernel) pExtraF2B60X110 pExtraF2B60X111
private theorem pExtraF2B60X1 : Done test (-1) uExtraF2B60X1 :=
  Done.join (x := uExtraF2B60X1) (by decide +kernel) pExtraF2B60X10 pExtraF2B60X11
private theorem pExtraF2B60X : Done test (-1) uExtraF2B60X :=
  Done.join (x := uExtraF2B60X) (by decide +kernel) pExtraF2B60X0 pExtraF2B60X1

theorem ExtraF2B60 : Done test (-1) ((Job.root corner2).follow [true, false, true, true, false, false, false, true, true]) := pExtraF2B60X
#print axioms FivePairs.ExtraFaces.ExtraF2B60

end FivePairs.ExtraFaces
