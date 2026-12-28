module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B66X := ((Job.root corner2).follow [true, false, true, true, false, true, false, true, true])
private def uExtraF2B66X0 := uExtraF2B66X.child false
private def uExtraF2B66X00 := uExtraF2B66X0.child false
private def uExtraF2B66X000 := uExtraF2B66X00.child false
private theorem pExtraF2B66X000 : Done test (-1) uExtraF2B66X000 := ⟨by decide +kernel⟩
private def uExtraF2B66X001 := uExtraF2B66X00.child true
private def uExtraF2B66X0010 := uExtraF2B66X001.child false
private def uExtraF2B66X00100 := uExtraF2B66X0010.child false
private theorem pExtraF2B66X00100 : Done test (-1) uExtraF2B66X00100 := ⟨by decide +kernel⟩
private def uExtraF2B66X00101 := uExtraF2B66X0010.child true
private theorem pExtraF2B66X00101 : Done test (-1) uExtraF2B66X00101 := ⟨by decide +kernel⟩
private theorem pExtraF2B66X0010 : Done test (-1) uExtraF2B66X0010 :=
  Done.join (x := uExtraF2B66X0010) (by decide +kernel) pExtraF2B66X00100 pExtraF2B66X00101
private def uExtraF2B66X0011 := uExtraF2B66X001.child true
private theorem pExtraF2B66X0011 : Done test (-1) uExtraF2B66X0011 := ⟨by decide +kernel⟩
private theorem pExtraF2B66X001 : Done test (-1) uExtraF2B66X001 :=
  Done.join (x := uExtraF2B66X001) (by decide +kernel) pExtraF2B66X0010 pExtraF2B66X0011
private theorem pExtraF2B66X00 : Done test (-1) uExtraF2B66X00 :=
  Done.join (x := uExtraF2B66X00) (by decide +kernel) pExtraF2B66X000 pExtraF2B66X001
private def uExtraF2B66X01 := uExtraF2B66X0.child true
private def uExtraF2B66X010 := uExtraF2B66X01.child false
private theorem pExtraF2B66X010 : Done test (-1) uExtraF2B66X010 := ⟨by decide +kernel⟩
private def uExtraF2B66X011 := uExtraF2B66X01.child true
private def uExtraF2B66X0110 := uExtraF2B66X011.child false
private def uExtraF2B66X01100 := uExtraF2B66X0110.child false
private theorem pExtraF2B66X01100 : Done test (-1) uExtraF2B66X01100 := ⟨by decide +kernel⟩
private def uExtraF2B66X01101 := uExtraF2B66X0110.child true
private theorem pExtraF2B66X01101 : Done test (-1) uExtraF2B66X01101 := ⟨by decide +kernel⟩
private theorem pExtraF2B66X0110 : Done test (-1) uExtraF2B66X0110 :=
  Done.join (x := uExtraF2B66X0110) (by decide +kernel) pExtraF2B66X01100 pExtraF2B66X01101
private def uExtraF2B66X0111 := uExtraF2B66X011.child true
private def uExtraF2B66X01110 := uExtraF2B66X0111.child false
private theorem pExtraF2B66X01110 : Done test (-1) uExtraF2B66X01110 := ⟨by decide +kernel⟩
private def uExtraF2B66X01111 := uExtraF2B66X0111.child true
private theorem pExtraF2B66X01111 : Done test (-1) uExtraF2B66X01111 := ⟨by decide +kernel⟩
private theorem pExtraF2B66X0111 : Done test (-1) uExtraF2B66X0111 :=
  Done.join (x := uExtraF2B66X0111) (by decide +kernel) pExtraF2B66X01110 pExtraF2B66X01111
private theorem pExtraF2B66X011 : Done test (-1) uExtraF2B66X011 :=
  Done.join (x := uExtraF2B66X011) (by decide +kernel) pExtraF2B66X0110 pExtraF2B66X0111
private theorem pExtraF2B66X01 : Done test (-1) uExtraF2B66X01 :=
  Done.join (x := uExtraF2B66X01) (by decide +kernel) pExtraF2B66X010 pExtraF2B66X011
private theorem pExtraF2B66X0 : Done test (-1) uExtraF2B66X0 :=
  Done.join (x := uExtraF2B66X0) (by decide +kernel) pExtraF2B66X00 pExtraF2B66X01
private def uExtraF2B66X1 := uExtraF2B66X.child true
private def uExtraF2B66X10 := uExtraF2B66X1.child false
private def uExtraF2B66X100 := uExtraF2B66X10.child false
private theorem pExtraF2B66X100 : Done test (-1) uExtraF2B66X100 := ⟨by decide +kernel⟩
private def uExtraF2B66X101 := uExtraF2B66X10.child true
private def uExtraF2B66X1010 := uExtraF2B66X101.child false
private def uExtraF2B66X10100 := uExtraF2B66X1010.child false
private theorem pExtraF2B66X10100 : Done test (-1) uExtraF2B66X10100 := ⟨by decide +kernel⟩
private def uExtraF2B66X10101 := uExtraF2B66X1010.child true
private theorem pExtraF2B66X10101 : Done test (-1) uExtraF2B66X10101 := ⟨by decide +kernel⟩
private theorem pExtraF2B66X1010 : Done test (-1) uExtraF2B66X1010 :=
  Done.join (x := uExtraF2B66X1010) (by decide +kernel) pExtraF2B66X10100 pExtraF2B66X10101
private def uExtraF2B66X1011 := uExtraF2B66X101.child true
private theorem pExtraF2B66X1011 : Done test (-1) uExtraF2B66X1011 := ⟨by decide +kernel⟩
private theorem pExtraF2B66X101 : Done test (-1) uExtraF2B66X101 :=
  Done.join (x := uExtraF2B66X101) (by decide +kernel) pExtraF2B66X1010 pExtraF2B66X1011
private theorem pExtraF2B66X10 : Done test (-1) uExtraF2B66X10 :=
  Done.join (x := uExtraF2B66X10) (by decide +kernel) pExtraF2B66X100 pExtraF2B66X101
private def uExtraF2B66X11 := uExtraF2B66X1.child true
private def uExtraF2B66X110 := uExtraF2B66X11.child false
private theorem pExtraF2B66X110 : Done test (-1) uExtraF2B66X110 := ⟨by decide +kernel⟩
private def uExtraF2B66X111 := uExtraF2B66X11.child true
private def uExtraF2B66X1110 := uExtraF2B66X111.child false
private def uExtraF2B66X11100 := uExtraF2B66X1110.child false
private theorem pExtraF2B66X11100 : Done test (-1) uExtraF2B66X11100 := ⟨by decide +kernel⟩
private def uExtraF2B66X11101 := uExtraF2B66X1110.child true
private theorem pExtraF2B66X11101 : Done test (-1) uExtraF2B66X11101 := ⟨by decide +kernel⟩
private theorem pExtraF2B66X1110 : Done test (-1) uExtraF2B66X1110 :=
  Done.join (x := uExtraF2B66X1110) (by decide +kernel) pExtraF2B66X11100 pExtraF2B66X11101
private def uExtraF2B66X1111 := uExtraF2B66X111.child true
private def uExtraF2B66X11110 := uExtraF2B66X1111.child false
private theorem pExtraF2B66X11110 : Done test (-1) uExtraF2B66X11110 := ⟨by decide +kernel⟩
private def uExtraF2B66X11111 := uExtraF2B66X1111.child true
private theorem pExtraF2B66X11111 : Done test (-1) uExtraF2B66X11111 := ⟨by decide +kernel⟩
private theorem pExtraF2B66X1111 : Done test (-1) uExtraF2B66X1111 :=
  Done.join (x := uExtraF2B66X1111) (by decide +kernel) pExtraF2B66X11110 pExtraF2B66X11111
private theorem pExtraF2B66X111 : Done test (-1) uExtraF2B66X111 :=
  Done.join (x := uExtraF2B66X111) (by decide +kernel) pExtraF2B66X1110 pExtraF2B66X1111
private theorem pExtraF2B66X11 : Done test (-1) uExtraF2B66X11 :=
  Done.join (x := uExtraF2B66X11) (by decide +kernel) pExtraF2B66X110 pExtraF2B66X111
private theorem pExtraF2B66X1 : Done test (-1) uExtraF2B66X1 :=
  Done.join (x := uExtraF2B66X1) (by decide +kernel) pExtraF2B66X10 pExtraF2B66X11
private theorem pExtraF2B66X : Done test (-1) uExtraF2B66X :=
  Done.join (x := uExtraF2B66X) (by decide +kernel) pExtraF2B66X0 pExtraF2B66X1

theorem ExtraF2B66 : Done test (-1) ((Job.root corner2).follow [true, false, true, true, false, true, false, true, true]) := pExtraF2B66X
#print axioms FivePairs.ExtraFaces.ExtraF2B66

end FivePairs.ExtraFaces
