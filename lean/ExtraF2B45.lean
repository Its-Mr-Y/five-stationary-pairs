module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B45X := ((Job.root corner2).follow [false, true, true, true, true, false, true, false])
private def uExtraF2B45X0 := uExtraF2B45X.child false
private def uExtraF2B45X00 := uExtraF2B45X0.child false
private def uExtraF2B45X000 := uExtraF2B45X00.child false
private def uExtraF2B45X0000 := uExtraF2B45X000.child false
private theorem pExtraF2B45X0000 : Done test (-1) uExtraF2B45X0000 := ⟨by decide +kernel⟩
private def uExtraF2B45X0001 := uExtraF2B45X000.child true
private def uExtraF2B45X00010 := uExtraF2B45X0001.child false
private def uExtraF2B45X000100 := uExtraF2B45X00010.child false
private theorem pExtraF2B45X000100 : Done test (-1) uExtraF2B45X000100 := ⟨by decide +kernel⟩
private def uExtraF2B45X000101 := uExtraF2B45X00010.child true
private theorem pExtraF2B45X000101 : Done test (-1) uExtraF2B45X000101 := ⟨by decide +kernel⟩
private theorem pExtraF2B45X00010 : Done test (-1) uExtraF2B45X00010 :=
  Done.join (x := uExtraF2B45X00010) (by decide +kernel) pExtraF2B45X000100 pExtraF2B45X000101
private def uExtraF2B45X00011 := uExtraF2B45X0001.child true
private theorem pExtraF2B45X00011 : Done test (-1) uExtraF2B45X00011 := ⟨by decide +kernel⟩
private theorem pExtraF2B45X0001 : Done test (-1) uExtraF2B45X0001 :=
  Done.join (x := uExtraF2B45X0001) (by decide +kernel) pExtraF2B45X00010 pExtraF2B45X00011
private theorem pExtraF2B45X000 : Done test (-1) uExtraF2B45X000 :=
  Done.join (x := uExtraF2B45X000) (by decide +kernel) pExtraF2B45X0000 pExtraF2B45X0001
private def uExtraF2B45X001 := uExtraF2B45X00.child true
private def uExtraF2B45X0010 := uExtraF2B45X001.child false
private theorem pExtraF2B45X0010 : Done test (-1) uExtraF2B45X0010 := ⟨by decide +kernel⟩
private def uExtraF2B45X0011 := uExtraF2B45X001.child true
private def uExtraF2B45X00110 := uExtraF2B45X0011.child false
private def uExtraF2B45X001100 := uExtraF2B45X00110.child false
private theorem pExtraF2B45X001100 : Done test (-1) uExtraF2B45X001100 := ⟨by decide +kernel⟩
private def uExtraF2B45X001101 := uExtraF2B45X00110.child true
private theorem pExtraF2B45X001101 : Done test (-1) uExtraF2B45X001101 := ⟨by decide +kernel⟩
private theorem pExtraF2B45X00110 : Done test (-1) uExtraF2B45X00110 :=
  Done.join (x := uExtraF2B45X00110) (by decide +kernel) pExtraF2B45X001100 pExtraF2B45X001101
private def uExtraF2B45X00111 := uExtraF2B45X0011.child true
private def uExtraF2B45X001110 := uExtraF2B45X00111.child false
private theorem pExtraF2B45X001110 : Done test (-1) uExtraF2B45X001110 := ⟨by decide +kernel⟩
private def uExtraF2B45X001111 := uExtraF2B45X00111.child true
private theorem pExtraF2B45X001111 : Done test (-1) uExtraF2B45X001111 := ⟨by decide +kernel⟩
private theorem pExtraF2B45X00111 : Done test (-1) uExtraF2B45X00111 :=
  Done.join (x := uExtraF2B45X00111) (by decide +kernel) pExtraF2B45X001110 pExtraF2B45X001111
private theorem pExtraF2B45X0011 : Done test (-1) uExtraF2B45X0011 :=
  Done.join (x := uExtraF2B45X0011) (by decide +kernel) pExtraF2B45X00110 pExtraF2B45X00111
private theorem pExtraF2B45X001 : Done test (-1) uExtraF2B45X001 :=
  Done.join (x := uExtraF2B45X001) (by decide +kernel) pExtraF2B45X0010 pExtraF2B45X0011
private theorem pExtraF2B45X00 : Done test (-1) uExtraF2B45X00 :=
  Done.join (x := uExtraF2B45X00) (by decide +kernel) pExtraF2B45X000 pExtraF2B45X001
private def uExtraF2B45X01 := uExtraF2B45X0.child true
private def uExtraF2B45X010 := uExtraF2B45X01.child false
private def uExtraF2B45X0100 := uExtraF2B45X010.child false
private theorem pExtraF2B45X0100 : Done test (-1) uExtraF2B45X0100 := ⟨by decide +kernel⟩
private def uExtraF2B45X0101 := uExtraF2B45X010.child true
private def uExtraF2B45X01010 := uExtraF2B45X0101.child false
private def uExtraF2B45X010100 := uExtraF2B45X01010.child false
private theorem pExtraF2B45X010100 : Done test (-1) uExtraF2B45X010100 := ⟨by decide +kernel⟩
private def uExtraF2B45X010101 := uExtraF2B45X01010.child true
private theorem pExtraF2B45X010101 : Done test (-1) uExtraF2B45X010101 := ⟨by decide +kernel⟩
private theorem pExtraF2B45X01010 : Done test (-1) uExtraF2B45X01010 :=
  Done.join (x := uExtraF2B45X01010) (by decide +kernel) pExtraF2B45X010100 pExtraF2B45X010101
private def uExtraF2B45X01011 := uExtraF2B45X0101.child true
private theorem pExtraF2B45X01011 : Done test (-1) uExtraF2B45X01011 := ⟨by decide +kernel⟩
private theorem pExtraF2B45X0101 : Done test (-1) uExtraF2B45X0101 :=
  Done.join (x := uExtraF2B45X0101) (by decide +kernel) pExtraF2B45X01010 pExtraF2B45X01011
private theorem pExtraF2B45X010 : Done test (-1) uExtraF2B45X010 :=
  Done.join (x := uExtraF2B45X010) (by decide +kernel) pExtraF2B45X0100 pExtraF2B45X0101
private def uExtraF2B45X011 := uExtraF2B45X01.child true
private def uExtraF2B45X0110 := uExtraF2B45X011.child false
private theorem pExtraF2B45X0110 : Done test (-1) uExtraF2B45X0110 := ⟨by decide +kernel⟩
private def uExtraF2B45X0111 := uExtraF2B45X011.child true
private def uExtraF2B45X01110 := uExtraF2B45X0111.child false
private def uExtraF2B45X011100 := uExtraF2B45X01110.child false
private theorem pExtraF2B45X011100 : Done test (-1) uExtraF2B45X011100 := ⟨by decide +kernel⟩
private def uExtraF2B45X011101 := uExtraF2B45X01110.child true
private theorem pExtraF2B45X011101 : Done test (-1) uExtraF2B45X011101 := ⟨by decide +kernel⟩
private theorem pExtraF2B45X01110 : Done test (-1) uExtraF2B45X01110 :=
  Done.join (x := uExtraF2B45X01110) (by decide +kernel) pExtraF2B45X011100 pExtraF2B45X011101
private def uExtraF2B45X01111 := uExtraF2B45X0111.child true
private def uExtraF2B45X011110 := uExtraF2B45X01111.child false
private theorem pExtraF2B45X011110 : Done test (-1) uExtraF2B45X011110 := ⟨by decide +kernel⟩
private def uExtraF2B45X011111 := uExtraF2B45X01111.child true
private theorem pExtraF2B45X011111 : Done test (-1) uExtraF2B45X011111 := ⟨by decide +kernel⟩
private theorem pExtraF2B45X01111 : Done test (-1) uExtraF2B45X01111 :=
  Done.join (x := uExtraF2B45X01111) (by decide +kernel) pExtraF2B45X011110 pExtraF2B45X011111
private theorem pExtraF2B45X0111 : Done test (-1) uExtraF2B45X0111 :=
  Done.join (x := uExtraF2B45X0111) (by decide +kernel) pExtraF2B45X01110 pExtraF2B45X01111
private theorem pExtraF2B45X011 : Done test (-1) uExtraF2B45X011 :=
  Done.join (x := uExtraF2B45X011) (by decide +kernel) pExtraF2B45X0110 pExtraF2B45X0111
private theorem pExtraF2B45X01 : Done test (-1) uExtraF2B45X01 :=
  Done.join (x := uExtraF2B45X01) (by decide +kernel) pExtraF2B45X010 pExtraF2B45X011
private theorem pExtraF2B45X0 : Done test (-1) uExtraF2B45X0 :=
  Done.join (x := uExtraF2B45X0) (by decide +kernel) pExtraF2B45X00 pExtraF2B45X01
private def uExtraF2B45X1 := uExtraF2B45X.child true
private def uExtraF2B45X10 := uExtraF2B45X1.child false
private def uExtraF2B45X100 := uExtraF2B45X10.child false
private theorem pExtraF2B45X100 : Done test (-1) uExtraF2B45X100 := ⟨by decide +kernel⟩
private def uExtraF2B45X101 := uExtraF2B45X10.child true
private def uExtraF2B45X1010 := uExtraF2B45X101.child false
private theorem pExtraF2B45X1010 : Done test (-1) uExtraF2B45X1010 := ⟨by decide +kernel⟩
private def uExtraF2B45X1011 := uExtraF2B45X101.child true
private def uExtraF2B45X10110 := uExtraF2B45X1011.child false
private def uExtraF2B45X101100 := uExtraF2B45X10110.child false
private theorem pExtraF2B45X101100 : Done test (-1) uExtraF2B45X101100 := ⟨by decide +kernel⟩
private def uExtraF2B45X101101 := uExtraF2B45X10110.child true
private theorem pExtraF2B45X101101 : Done test (-1) uExtraF2B45X101101 := ⟨by decide +kernel⟩
private theorem pExtraF2B45X10110 : Done test (-1) uExtraF2B45X10110 :=
  Done.join (x := uExtraF2B45X10110) (by decide +kernel) pExtraF2B45X101100 pExtraF2B45X101101
private def uExtraF2B45X10111 := uExtraF2B45X1011.child true
private theorem pExtraF2B45X10111 : Done test (-1) uExtraF2B45X10111 := ⟨by decide +kernel⟩
private theorem pExtraF2B45X1011 : Done test (-1) uExtraF2B45X1011 :=
  Done.join (x := uExtraF2B45X1011) (by decide +kernel) pExtraF2B45X10110 pExtraF2B45X10111
private theorem pExtraF2B45X101 : Done test (-1) uExtraF2B45X101 :=
  Done.join (x := uExtraF2B45X101) (by decide +kernel) pExtraF2B45X1010 pExtraF2B45X1011
private theorem pExtraF2B45X10 : Done test (-1) uExtraF2B45X10 :=
  Done.join (x := uExtraF2B45X10) (by decide +kernel) pExtraF2B45X100 pExtraF2B45X101
private def uExtraF2B45X11 := uExtraF2B45X1.child true
private def uExtraF2B45X110 := uExtraF2B45X11.child false
private theorem pExtraF2B45X110 : Done test (-1) uExtraF2B45X110 := ⟨by decide +kernel⟩
private def uExtraF2B45X111 := uExtraF2B45X11.child true
private def uExtraF2B45X1110 := uExtraF2B45X111.child false
private theorem pExtraF2B45X1110 : Done test (-1) uExtraF2B45X1110 := ⟨by decide +kernel⟩
private def uExtraF2B45X1111 := uExtraF2B45X111.child true
private def uExtraF2B45X11110 := uExtraF2B45X1111.child false
private def uExtraF2B45X111100 := uExtraF2B45X11110.child false
private theorem pExtraF2B45X111100 : Done test (-1) uExtraF2B45X111100 := ⟨by decide +kernel⟩
private def uExtraF2B45X111101 := uExtraF2B45X11110.child true
private theorem pExtraF2B45X111101 : Done test (-1) uExtraF2B45X111101 := ⟨by decide +kernel⟩
private theorem pExtraF2B45X11110 : Done test (-1) uExtraF2B45X11110 :=
  Done.join (x := uExtraF2B45X11110) (by decide +kernel) pExtraF2B45X111100 pExtraF2B45X111101
private def uExtraF2B45X11111 := uExtraF2B45X1111.child true
private theorem pExtraF2B45X11111 : Done test (-1) uExtraF2B45X11111 := ⟨by decide +kernel⟩
private theorem pExtraF2B45X1111 : Done test (-1) uExtraF2B45X1111 :=
  Done.join (x := uExtraF2B45X1111) (by decide +kernel) pExtraF2B45X11110 pExtraF2B45X11111
private theorem pExtraF2B45X111 : Done test (-1) uExtraF2B45X111 :=
  Done.join (x := uExtraF2B45X111) (by decide +kernel) pExtraF2B45X1110 pExtraF2B45X1111
private theorem pExtraF2B45X11 : Done test (-1) uExtraF2B45X11 :=
  Done.join (x := uExtraF2B45X11) (by decide +kernel) pExtraF2B45X110 pExtraF2B45X111
private theorem pExtraF2B45X1 : Done test (-1) uExtraF2B45X1 :=
  Done.join (x := uExtraF2B45X1) (by decide +kernel) pExtraF2B45X10 pExtraF2B45X11
private theorem pExtraF2B45X : Done test (-1) uExtraF2B45X :=
  Done.join (x := uExtraF2B45X) (by decide +kernel) pExtraF2B45X0 pExtraF2B45X1

theorem ExtraF2B45 : Done test (-1) ((Job.root corner2).follow [false, true, true, true, true, false, true, false]) := pExtraF2B45X
#print axioms FivePairs.ExtraFaces.ExtraF2B45

end FivePairs.ExtraFaces
