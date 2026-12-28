module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B52X := ((Job.root corner2).follow [false, true, true, true, true, true, true, false])
private def uExtraF2B52X0 := uExtraF2B52X.child false
private def uExtraF2B52X00 := uExtraF2B52X0.child false
private def uExtraF2B52X000 := uExtraF2B52X00.child false
private def uExtraF2B52X0000 := uExtraF2B52X000.child false
private theorem pExtraF2B52X0000 : Done test (-1) uExtraF2B52X0000 := ⟨by decide +kernel⟩
private def uExtraF2B52X0001 := uExtraF2B52X000.child true
private def uExtraF2B52X00010 := uExtraF2B52X0001.child false
private def uExtraF2B52X000100 := uExtraF2B52X00010.child false
private theorem pExtraF2B52X000100 : Done test (-1) uExtraF2B52X000100 := ⟨by decide +kernel⟩
private def uExtraF2B52X000101 := uExtraF2B52X00010.child true
private theorem pExtraF2B52X000101 : Done test (-1) uExtraF2B52X000101 := ⟨by decide +kernel⟩
private theorem pExtraF2B52X00010 : Done test (-1) uExtraF2B52X00010 :=
  Done.join (x := uExtraF2B52X00010) (by decide +kernel) pExtraF2B52X000100 pExtraF2B52X000101
private def uExtraF2B52X00011 := uExtraF2B52X0001.child true
private theorem pExtraF2B52X00011 : Done test (-1) uExtraF2B52X00011 := ⟨by decide +kernel⟩
private theorem pExtraF2B52X0001 : Done test (-1) uExtraF2B52X0001 :=
  Done.join (x := uExtraF2B52X0001) (by decide +kernel) pExtraF2B52X00010 pExtraF2B52X00011
private theorem pExtraF2B52X000 : Done test (-1) uExtraF2B52X000 :=
  Done.join (x := uExtraF2B52X000) (by decide +kernel) pExtraF2B52X0000 pExtraF2B52X0001
private def uExtraF2B52X001 := uExtraF2B52X00.child true
private def uExtraF2B52X0010 := uExtraF2B52X001.child false
private theorem pExtraF2B52X0010 : Done test (-1) uExtraF2B52X0010 := ⟨by decide +kernel⟩
private def uExtraF2B52X0011 := uExtraF2B52X001.child true
private def uExtraF2B52X00110 := uExtraF2B52X0011.child false
private def uExtraF2B52X001100 := uExtraF2B52X00110.child false
private theorem pExtraF2B52X001100 : Done test (-1) uExtraF2B52X001100 := ⟨by decide +kernel⟩
private def uExtraF2B52X001101 := uExtraF2B52X00110.child true
private theorem pExtraF2B52X001101 : Done test (-1) uExtraF2B52X001101 := ⟨by decide +kernel⟩
private theorem pExtraF2B52X00110 : Done test (-1) uExtraF2B52X00110 :=
  Done.join (x := uExtraF2B52X00110) (by decide +kernel) pExtraF2B52X001100 pExtraF2B52X001101
private def uExtraF2B52X00111 := uExtraF2B52X0011.child true
private def uExtraF2B52X001110 := uExtraF2B52X00111.child false
private theorem pExtraF2B52X001110 : Done test (-1) uExtraF2B52X001110 := ⟨by decide +kernel⟩
private def uExtraF2B52X001111 := uExtraF2B52X00111.child true
private theorem pExtraF2B52X001111 : Done test (-1) uExtraF2B52X001111 := ⟨by decide +kernel⟩
private theorem pExtraF2B52X00111 : Done test (-1) uExtraF2B52X00111 :=
  Done.join (x := uExtraF2B52X00111) (by decide +kernel) pExtraF2B52X001110 pExtraF2B52X001111
private theorem pExtraF2B52X0011 : Done test (-1) uExtraF2B52X0011 :=
  Done.join (x := uExtraF2B52X0011) (by decide +kernel) pExtraF2B52X00110 pExtraF2B52X00111
private theorem pExtraF2B52X001 : Done test (-1) uExtraF2B52X001 :=
  Done.join (x := uExtraF2B52X001) (by decide +kernel) pExtraF2B52X0010 pExtraF2B52X0011
private theorem pExtraF2B52X00 : Done test (-1) uExtraF2B52X00 :=
  Done.join (x := uExtraF2B52X00) (by decide +kernel) pExtraF2B52X000 pExtraF2B52X001
private def uExtraF2B52X01 := uExtraF2B52X0.child true
private def uExtraF2B52X010 := uExtraF2B52X01.child false
private def uExtraF2B52X0100 := uExtraF2B52X010.child false
private theorem pExtraF2B52X0100 : Done test (-1) uExtraF2B52X0100 := ⟨by decide +kernel⟩
private def uExtraF2B52X0101 := uExtraF2B52X010.child true
private def uExtraF2B52X01010 := uExtraF2B52X0101.child false
private theorem pExtraF2B52X01010 : Done test (-1) uExtraF2B52X01010 := ⟨by decide +kernel⟩
private def uExtraF2B52X01011 := uExtraF2B52X0101.child true
private theorem pExtraF2B52X01011 : Done test (-1) uExtraF2B52X01011 := ⟨by decide +kernel⟩
private theorem pExtraF2B52X0101 : Done test (-1) uExtraF2B52X0101 :=
  Done.join (x := uExtraF2B52X0101) (by decide +kernel) pExtraF2B52X01010 pExtraF2B52X01011
private theorem pExtraF2B52X010 : Done test (-1) uExtraF2B52X010 :=
  Done.join (x := uExtraF2B52X010) (by decide +kernel) pExtraF2B52X0100 pExtraF2B52X0101
private def uExtraF2B52X011 := uExtraF2B52X01.child true
private def uExtraF2B52X0110 := uExtraF2B52X011.child false
private theorem pExtraF2B52X0110 : Done test (-1) uExtraF2B52X0110 := ⟨by decide +kernel⟩
private def uExtraF2B52X0111 := uExtraF2B52X011.child true
private def uExtraF2B52X01110 := uExtraF2B52X0111.child false
private def uExtraF2B52X011100 := uExtraF2B52X01110.child false
private theorem pExtraF2B52X011100 : Done test (-1) uExtraF2B52X011100 := ⟨by decide +kernel⟩
private def uExtraF2B52X011101 := uExtraF2B52X01110.child true
private theorem pExtraF2B52X011101 : Done test (-1) uExtraF2B52X011101 := ⟨by decide +kernel⟩
private theorem pExtraF2B52X01110 : Done test (-1) uExtraF2B52X01110 :=
  Done.join (x := uExtraF2B52X01110) (by decide +kernel) pExtraF2B52X011100 pExtraF2B52X011101
private def uExtraF2B52X01111 := uExtraF2B52X0111.child true
private def uExtraF2B52X011110 := uExtraF2B52X01111.child false
private theorem pExtraF2B52X011110 : Done test (-1) uExtraF2B52X011110 := ⟨by decide +kernel⟩
private def uExtraF2B52X011111 := uExtraF2B52X01111.child true
private theorem pExtraF2B52X011111 : Done test (-1) uExtraF2B52X011111 := ⟨by decide +kernel⟩
private theorem pExtraF2B52X01111 : Done test (-1) uExtraF2B52X01111 :=
  Done.join (x := uExtraF2B52X01111) (by decide +kernel) pExtraF2B52X011110 pExtraF2B52X011111
private theorem pExtraF2B52X0111 : Done test (-1) uExtraF2B52X0111 :=
  Done.join (x := uExtraF2B52X0111) (by decide +kernel) pExtraF2B52X01110 pExtraF2B52X01111
private theorem pExtraF2B52X011 : Done test (-1) uExtraF2B52X011 :=
  Done.join (x := uExtraF2B52X011) (by decide +kernel) pExtraF2B52X0110 pExtraF2B52X0111
private theorem pExtraF2B52X01 : Done test (-1) uExtraF2B52X01 :=
  Done.join (x := uExtraF2B52X01) (by decide +kernel) pExtraF2B52X010 pExtraF2B52X011
private theorem pExtraF2B52X0 : Done test (-1) uExtraF2B52X0 :=
  Done.join (x := uExtraF2B52X0) (by decide +kernel) pExtraF2B52X00 pExtraF2B52X01
private def uExtraF2B52X1 := uExtraF2B52X.child true
private def uExtraF2B52X10 := uExtraF2B52X1.child false
private def uExtraF2B52X100 := uExtraF2B52X10.child false
private theorem pExtraF2B52X100 : Done test (-1) uExtraF2B52X100 := ⟨by decide +kernel⟩
private def uExtraF2B52X101 := uExtraF2B52X10.child true
private def uExtraF2B52X1010 := uExtraF2B52X101.child false
private theorem pExtraF2B52X1010 : Done test (-1) uExtraF2B52X1010 := ⟨by decide +kernel⟩
private def uExtraF2B52X1011 := uExtraF2B52X101.child true
private def uExtraF2B52X10110 := uExtraF2B52X1011.child false
private def uExtraF2B52X101100 := uExtraF2B52X10110.child false
private theorem pExtraF2B52X101100 : Done test (-1) uExtraF2B52X101100 := ⟨by decide +kernel⟩
private def uExtraF2B52X101101 := uExtraF2B52X10110.child true
private theorem pExtraF2B52X101101 : Done test (-1) uExtraF2B52X101101 := ⟨by decide +kernel⟩
private theorem pExtraF2B52X10110 : Done test (-1) uExtraF2B52X10110 :=
  Done.join (x := uExtraF2B52X10110) (by decide +kernel) pExtraF2B52X101100 pExtraF2B52X101101
private def uExtraF2B52X10111 := uExtraF2B52X1011.child true
private theorem pExtraF2B52X10111 : Done test (-1) uExtraF2B52X10111 := ⟨by decide +kernel⟩
private theorem pExtraF2B52X1011 : Done test (-1) uExtraF2B52X1011 :=
  Done.join (x := uExtraF2B52X1011) (by decide +kernel) pExtraF2B52X10110 pExtraF2B52X10111
private theorem pExtraF2B52X101 : Done test (-1) uExtraF2B52X101 :=
  Done.join (x := uExtraF2B52X101) (by decide +kernel) pExtraF2B52X1010 pExtraF2B52X1011
private theorem pExtraF2B52X10 : Done test (-1) uExtraF2B52X10 :=
  Done.join (x := uExtraF2B52X10) (by decide +kernel) pExtraF2B52X100 pExtraF2B52X101
private def uExtraF2B52X11 := uExtraF2B52X1.child true
private def uExtraF2B52X110 := uExtraF2B52X11.child false
private theorem pExtraF2B52X110 : Done test (-1) uExtraF2B52X110 := ⟨by decide +kernel⟩
private def uExtraF2B52X111 := uExtraF2B52X11.child true
private def uExtraF2B52X1110 := uExtraF2B52X111.child false
private theorem pExtraF2B52X1110 : Done test (-1) uExtraF2B52X1110 := ⟨by decide +kernel⟩
private def uExtraF2B52X1111 := uExtraF2B52X111.child true
private def uExtraF2B52X11110 := uExtraF2B52X1111.child false
private def uExtraF2B52X111100 := uExtraF2B52X11110.child false
private theorem pExtraF2B52X111100 : Done test (-1) uExtraF2B52X111100 := ⟨by decide +kernel⟩
private def uExtraF2B52X111101 := uExtraF2B52X11110.child true
private theorem pExtraF2B52X111101 : Done test (-1) uExtraF2B52X111101 := ⟨by decide +kernel⟩
private theorem pExtraF2B52X11110 : Done test (-1) uExtraF2B52X11110 :=
  Done.join (x := uExtraF2B52X11110) (by decide +kernel) pExtraF2B52X111100 pExtraF2B52X111101
private def uExtraF2B52X11111 := uExtraF2B52X1111.child true
private theorem pExtraF2B52X11111 : Done test (-1) uExtraF2B52X11111 := ⟨by decide +kernel⟩
private theorem pExtraF2B52X1111 : Done test (-1) uExtraF2B52X1111 :=
  Done.join (x := uExtraF2B52X1111) (by decide +kernel) pExtraF2B52X11110 pExtraF2B52X11111
private theorem pExtraF2B52X111 : Done test (-1) uExtraF2B52X111 :=
  Done.join (x := uExtraF2B52X111) (by decide +kernel) pExtraF2B52X1110 pExtraF2B52X1111
private theorem pExtraF2B52X11 : Done test (-1) uExtraF2B52X11 :=
  Done.join (x := uExtraF2B52X11) (by decide +kernel) pExtraF2B52X110 pExtraF2B52X111
private theorem pExtraF2B52X1 : Done test (-1) uExtraF2B52X1 :=
  Done.join (x := uExtraF2B52X1) (by decide +kernel) pExtraF2B52X10 pExtraF2B52X11
private theorem pExtraF2B52X : Done test (-1) uExtraF2B52X :=
  Done.join (x := uExtraF2B52X) (by decide +kernel) pExtraF2B52X0 pExtraF2B52X1

theorem ExtraF2B52 : Done test (-1) ((Job.root corner2).follow [false, true, true, true, true, true, true, false]) := pExtraF2B52X
#print axioms FivePairs.ExtraFaces.ExtraF2B52

end FivePairs.ExtraFaces
