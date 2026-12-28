module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF6B7X := ((Job.root corner6).follow [false, true, true, true, true])
private def uExtraF6B7X0 := uExtraF6B7X.child false
private def uExtraF6B7X00 := uExtraF6B7X0.child false
private def uExtraF6B7X000 := uExtraF6B7X00.child false
private theorem pExtraF6B7X000 : Done test 1 uExtraF6B7X000 := ⟨by decide +kernel⟩
private def uExtraF6B7X001 := uExtraF6B7X00.child true
private def uExtraF6B7X0010 := uExtraF6B7X001.child false
private def uExtraF6B7X00100 := uExtraF6B7X0010.child false
private theorem pExtraF6B7X00100 : Done test 1 uExtraF6B7X00100 := ⟨by decide +kernel⟩
private def uExtraF6B7X00101 := uExtraF6B7X0010.child true
private theorem pExtraF6B7X00101 : Done test 1 uExtraF6B7X00101 := ⟨by decide +kernel⟩
private theorem pExtraF6B7X0010 : Done test 1 uExtraF6B7X0010 :=
  Done.join (x := uExtraF6B7X0010) (by decide +kernel) pExtraF6B7X00100 pExtraF6B7X00101
private def uExtraF6B7X0011 := uExtraF6B7X001.child true
private def uExtraF6B7X00110 := uExtraF6B7X0011.child false
private theorem pExtraF6B7X00110 : Done test 1 uExtraF6B7X00110 := ⟨by decide +kernel⟩
private def uExtraF6B7X00111 := uExtraF6B7X0011.child true
private theorem pExtraF6B7X00111 : Done test 1 uExtraF6B7X00111 := ⟨by decide +kernel⟩
private theorem pExtraF6B7X0011 : Done test 1 uExtraF6B7X0011 :=
  Done.join (x := uExtraF6B7X0011) (by decide +kernel) pExtraF6B7X00110 pExtraF6B7X00111
private theorem pExtraF6B7X001 : Done test 1 uExtraF6B7X001 :=
  Done.join (x := uExtraF6B7X001) (by decide +kernel) pExtraF6B7X0010 pExtraF6B7X0011
private theorem pExtraF6B7X00 : Done test 1 uExtraF6B7X00 :=
  Done.join (x := uExtraF6B7X00) (by decide +kernel) pExtraF6B7X000 pExtraF6B7X001
private def uExtraF6B7X01 := uExtraF6B7X0.child true
private def uExtraF6B7X010 := uExtraF6B7X01.child false
private theorem pExtraF6B7X010 : Done test 1 uExtraF6B7X010 := ⟨by decide +kernel⟩
private def uExtraF6B7X011 := uExtraF6B7X01.child true
private def uExtraF6B7X0110 := uExtraF6B7X011.child false
private def uExtraF6B7X01100 := uExtraF6B7X0110.child false
private def uExtraF6B7X011000 := uExtraF6B7X01100.child false
private theorem pExtraF6B7X011000 : Done test 1 uExtraF6B7X011000 := ⟨by decide +kernel⟩
private def uExtraF6B7X011001 := uExtraF6B7X01100.child true
private theorem pExtraF6B7X011001 : Done test 1 uExtraF6B7X011001 := ⟨by decide +kernel⟩
private theorem pExtraF6B7X01100 : Done test 1 uExtraF6B7X01100 :=
  Done.join (x := uExtraF6B7X01100) (by decide +kernel) pExtraF6B7X011000 pExtraF6B7X011001
private def uExtraF6B7X01101 := uExtraF6B7X0110.child true
private def uExtraF6B7X011010 := uExtraF6B7X01101.child false
private theorem pExtraF6B7X011010 : Done test 1 uExtraF6B7X011010 := ⟨by decide +kernel⟩
private def uExtraF6B7X011011 := uExtraF6B7X01101.child true
private theorem pExtraF6B7X011011 : Done test 1 uExtraF6B7X011011 := ⟨by decide +kernel⟩
private theorem pExtraF6B7X01101 : Done test 1 uExtraF6B7X01101 :=
  Done.join (x := uExtraF6B7X01101) (by decide +kernel) pExtraF6B7X011010 pExtraF6B7X011011
private theorem pExtraF6B7X0110 : Done test 1 uExtraF6B7X0110 :=
  Done.join (x := uExtraF6B7X0110) (by decide +kernel) pExtraF6B7X01100 pExtraF6B7X01101
private def uExtraF6B7X0111 := uExtraF6B7X011.child true
private def uExtraF6B7X01110 := uExtraF6B7X0111.child false
private def uExtraF6B7X011100 := uExtraF6B7X01110.child false
private theorem pExtraF6B7X011100 : Done test 1 uExtraF6B7X011100 := ⟨by decide +kernel⟩
private def uExtraF6B7X011101 := uExtraF6B7X01110.child true
private theorem pExtraF6B7X011101 : Done test 1 uExtraF6B7X011101 := ⟨by decide +kernel⟩
private theorem pExtraF6B7X01110 : Done test 1 uExtraF6B7X01110 :=
  Done.join (x := uExtraF6B7X01110) (by decide +kernel) pExtraF6B7X011100 pExtraF6B7X011101
private def uExtraF6B7X01111 := uExtraF6B7X0111.child true
private def uExtraF6B7X011110 := uExtraF6B7X01111.child false
private theorem pExtraF6B7X011110 : Done test 1 uExtraF6B7X011110 := ⟨by decide +kernel⟩
private def uExtraF6B7X011111 := uExtraF6B7X01111.child true
private theorem pExtraF6B7X011111 : Done test 1 uExtraF6B7X011111 := ⟨by decide +kernel⟩
private theorem pExtraF6B7X01111 : Done test 1 uExtraF6B7X01111 :=
  Done.join (x := uExtraF6B7X01111) (by decide +kernel) pExtraF6B7X011110 pExtraF6B7X011111
private theorem pExtraF6B7X0111 : Done test 1 uExtraF6B7X0111 :=
  Done.join (x := uExtraF6B7X0111) (by decide +kernel) pExtraF6B7X01110 pExtraF6B7X01111
private theorem pExtraF6B7X011 : Done test 1 uExtraF6B7X011 :=
  Done.join (x := uExtraF6B7X011) (by decide +kernel) pExtraF6B7X0110 pExtraF6B7X0111
private theorem pExtraF6B7X01 : Done test 1 uExtraF6B7X01 :=
  Done.join (x := uExtraF6B7X01) (by decide +kernel) pExtraF6B7X010 pExtraF6B7X011
private theorem pExtraF6B7X0 : Done test 1 uExtraF6B7X0 :=
  Done.join (x := uExtraF6B7X0) (by decide +kernel) pExtraF6B7X00 pExtraF6B7X01
private def uExtraF6B7X1 := uExtraF6B7X.child true
private def uExtraF6B7X10 := uExtraF6B7X1.child false
private def uExtraF6B7X100 := uExtraF6B7X10.child false
private theorem pExtraF6B7X100 : Done test 1 uExtraF6B7X100 := ⟨by decide +kernel⟩
private def uExtraF6B7X101 := uExtraF6B7X10.child true
private def uExtraF6B7X1010 := uExtraF6B7X101.child false
private def uExtraF6B7X10100 := uExtraF6B7X1010.child false
private theorem pExtraF6B7X10100 : Done test 1 uExtraF6B7X10100 := ⟨by decide +kernel⟩
private def uExtraF6B7X10101 := uExtraF6B7X1010.child true
private theorem pExtraF6B7X10101 : Done test 1 uExtraF6B7X10101 := ⟨by decide +kernel⟩
private theorem pExtraF6B7X1010 : Done test 1 uExtraF6B7X1010 :=
  Done.join (x := uExtraF6B7X1010) (by decide +kernel) pExtraF6B7X10100 pExtraF6B7X10101
private def uExtraF6B7X1011 := uExtraF6B7X101.child true
private def uExtraF6B7X10110 := uExtraF6B7X1011.child false
private theorem pExtraF6B7X10110 : Done test 1 uExtraF6B7X10110 := ⟨by decide +kernel⟩
private def uExtraF6B7X10111 := uExtraF6B7X1011.child true
private theorem pExtraF6B7X10111 : Done test 1 uExtraF6B7X10111 := ⟨by decide +kernel⟩
private theorem pExtraF6B7X1011 : Done test 1 uExtraF6B7X1011 :=
  Done.join (x := uExtraF6B7X1011) (by decide +kernel) pExtraF6B7X10110 pExtraF6B7X10111
private theorem pExtraF6B7X101 : Done test 1 uExtraF6B7X101 :=
  Done.join (x := uExtraF6B7X101) (by decide +kernel) pExtraF6B7X1010 pExtraF6B7X1011
private theorem pExtraF6B7X10 : Done test 1 uExtraF6B7X10 :=
  Done.join (x := uExtraF6B7X10) (by decide +kernel) pExtraF6B7X100 pExtraF6B7X101
private def uExtraF6B7X11 := uExtraF6B7X1.child true
private def uExtraF6B7X110 := uExtraF6B7X11.child false
private def uExtraF6B7X1100 := uExtraF6B7X110.child false
private theorem pExtraF6B7X1100 : Done test 1 uExtraF6B7X1100 := ⟨by decide +kernel⟩
private def uExtraF6B7X1101 := uExtraF6B7X110.child true
private theorem pExtraF6B7X1101 : Done test 1 uExtraF6B7X1101 := ⟨by decide +kernel⟩
private theorem pExtraF6B7X110 : Done test 1 uExtraF6B7X110 :=
  Done.join (x := uExtraF6B7X110) (by decide +kernel) pExtraF6B7X1100 pExtraF6B7X1101
private def uExtraF6B7X111 := uExtraF6B7X11.child true
private def uExtraF6B7X1110 := uExtraF6B7X111.child false
private def uExtraF6B7X11100 := uExtraF6B7X1110.child false
private def uExtraF6B7X111000 := uExtraF6B7X11100.child false
private theorem pExtraF6B7X111000 : Done test 1 uExtraF6B7X111000 := ⟨by decide +kernel⟩
private def uExtraF6B7X111001 := uExtraF6B7X11100.child true
private theorem pExtraF6B7X111001 : Done test 1 uExtraF6B7X111001 := ⟨by decide +kernel⟩
private theorem pExtraF6B7X11100 : Done test 1 uExtraF6B7X11100 :=
  Done.join (x := uExtraF6B7X11100) (by decide +kernel) pExtraF6B7X111000 pExtraF6B7X111001
private def uExtraF6B7X11101 := uExtraF6B7X1110.child true
private def uExtraF6B7X111010 := uExtraF6B7X11101.child false
private theorem pExtraF6B7X111010 : Done test 1 uExtraF6B7X111010 := ⟨by decide +kernel⟩
private def uExtraF6B7X111011 := uExtraF6B7X11101.child true
private theorem pExtraF6B7X111011 : Done test 1 uExtraF6B7X111011 := ⟨by decide +kernel⟩
private theorem pExtraF6B7X11101 : Done test 1 uExtraF6B7X11101 :=
  Done.join (x := uExtraF6B7X11101) (by decide +kernel) pExtraF6B7X111010 pExtraF6B7X111011
private theorem pExtraF6B7X1110 : Done test 1 uExtraF6B7X1110 :=
  Done.join (x := uExtraF6B7X1110) (by decide +kernel) pExtraF6B7X11100 pExtraF6B7X11101
private def uExtraF6B7X1111 := uExtraF6B7X111.child true
private def uExtraF6B7X11110 := uExtraF6B7X1111.child false
private def uExtraF6B7X111100 := uExtraF6B7X11110.child false
private theorem pExtraF6B7X111100 : Done test 1 uExtraF6B7X111100 := ⟨by decide +kernel⟩
private def uExtraF6B7X111101 := uExtraF6B7X11110.child true
private theorem pExtraF6B7X111101 : Done test 1 uExtraF6B7X111101 := ⟨by decide +kernel⟩
private theorem pExtraF6B7X11110 : Done test 1 uExtraF6B7X11110 :=
  Done.join (x := uExtraF6B7X11110) (by decide +kernel) pExtraF6B7X111100 pExtraF6B7X111101
private def uExtraF6B7X11111 := uExtraF6B7X1111.child true
private def uExtraF6B7X111110 := uExtraF6B7X11111.child false
private theorem pExtraF6B7X111110 : Done test 1 uExtraF6B7X111110 := ⟨by decide +kernel⟩
private def uExtraF6B7X111111 := uExtraF6B7X11111.child true
private theorem pExtraF6B7X111111 : Done test 1 uExtraF6B7X111111 := ⟨by decide +kernel⟩
private theorem pExtraF6B7X11111 : Done test 1 uExtraF6B7X11111 :=
  Done.join (x := uExtraF6B7X11111) (by decide +kernel) pExtraF6B7X111110 pExtraF6B7X111111
private theorem pExtraF6B7X1111 : Done test 1 uExtraF6B7X1111 :=
  Done.join (x := uExtraF6B7X1111) (by decide +kernel) pExtraF6B7X11110 pExtraF6B7X11111
private theorem pExtraF6B7X111 : Done test 1 uExtraF6B7X111 :=
  Done.join (x := uExtraF6B7X111) (by decide +kernel) pExtraF6B7X1110 pExtraF6B7X1111
private theorem pExtraF6B7X11 : Done test 1 uExtraF6B7X11 :=
  Done.join (x := uExtraF6B7X11) (by decide +kernel) pExtraF6B7X110 pExtraF6B7X111
private theorem pExtraF6B7X1 : Done test 1 uExtraF6B7X1 :=
  Done.join (x := uExtraF6B7X1) (by decide +kernel) pExtraF6B7X10 pExtraF6B7X11
private theorem pExtraF6B7X : Done test 1 uExtraF6B7X :=
  Done.join (x := uExtraF6B7X) (by decide +kernel) pExtraF6B7X0 pExtraF6B7X1

theorem ExtraF6B7 : Done test 1 ((Job.root corner6).follow [false, true, true, true, true]) := pExtraF6B7X
#print axioms FivePairs.ExtraFaces.ExtraF6B7

end FivePairs.ExtraFaces
