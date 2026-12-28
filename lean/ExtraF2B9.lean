module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B9X := ((Job.root corner2).follow [false, false, true, true, false, false, true])
private def uExtraF2B9X0 := uExtraF2B9X.child false
private def uExtraF2B9X00 := uExtraF2B9X0.child false
private theorem pExtraF2B9X00 : Done test (-1) uExtraF2B9X00 := ⟨by decide +kernel⟩
private def uExtraF2B9X01 := uExtraF2B9X0.child true
private def uExtraF2B9X010 := uExtraF2B9X01.child false
private theorem pExtraF2B9X010 : Done test (-1) uExtraF2B9X010 := ⟨by decide +kernel⟩
private def uExtraF2B9X011 := uExtraF2B9X01.child true
private def uExtraF2B9X0110 := uExtraF2B9X011.child false
private theorem pExtraF2B9X0110 : Done test (-1) uExtraF2B9X0110 := ⟨by decide +kernel⟩
private def uExtraF2B9X0111 := uExtraF2B9X011.child true
private theorem pExtraF2B9X0111 : Done test (-1) uExtraF2B9X0111 := ⟨by decide +kernel⟩
private theorem pExtraF2B9X011 : Done test (-1) uExtraF2B9X011 :=
  Done.join (x := uExtraF2B9X011) (by decide +kernel) pExtraF2B9X0110 pExtraF2B9X0111
private theorem pExtraF2B9X01 : Done test (-1) uExtraF2B9X01 :=
  Done.join (x := uExtraF2B9X01) (by decide +kernel) pExtraF2B9X010 pExtraF2B9X011
private theorem pExtraF2B9X0 : Done test (-1) uExtraF2B9X0 :=
  Done.join (x := uExtraF2B9X0) (by decide +kernel) pExtraF2B9X00 pExtraF2B9X01
private def uExtraF2B9X1 := uExtraF2B9X.child true
private def uExtraF2B9X10 := uExtraF2B9X1.child false
private def uExtraF2B9X100 := uExtraF2B9X10.child false
private def uExtraF2B9X1000 := uExtraF2B9X100.child false
private def uExtraF2B9X10000 := uExtraF2B9X1000.child false
private theorem pExtraF2B9X10000 : Done test (-1) uExtraF2B9X10000 := ⟨by decide +kernel⟩
private def uExtraF2B9X10001 := uExtraF2B9X1000.child true
private def uExtraF2B9X100010 := uExtraF2B9X10001.child false
private theorem pExtraF2B9X100010 : Done test (-1) uExtraF2B9X100010 := ⟨by decide +kernel⟩
private def uExtraF2B9X100011 := uExtraF2B9X10001.child true
private theorem pExtraF2B9X100011 : Done test (-1) uExtraF2B9X100011 := ⟨by decide +kernel⟩
private theorem pExtraF2B9X10001 : Done test (-1) uExtraF2B9X10001 :=
  Done.join (x := uExtraF2B9X10001) (by decide +kernel) pExtraF2B9X100010 pExtraF2B9X100011
private theorem pExtraF2B9X1000 : Done test (-1) uExtraF2B9X1000 :=
  Done.join (x := uExtraF2B9X1000) (by decide +kernel) pExtraF2B9X10000 pExtraF2B9X10001
private def uExtraF2B9X1001 := uExtraF2B9X100.child true
private theorem pExtraF2B9X1001 : Done test (-1) uExtraF2B9X1001 := ⟨by decide +kernel⟩
private theorem pExtraF2B9X100 : Done test (-1) uExtraF2B9X100 :=
  Done.join (x := uExtraF2B9X100) (by decide +kernel) pExtraF2B9X1000 pExtraF2B9X1001
private def uExtraF2B9X101 := uExtraF2B9X10.child true
private def uExtraF2B9X1010 := uExtraF2B9X101.child false
private def uExtraF2B9X10100 := uExtraF2B9X1010.child false
private theorem pExtraF2B9X10100 : Done test (-1) uExtraF2B9X10100 := ⟨by decide +kernel⟩
private def uExtraF2B9X10101 := uExtraF2B9X1010.child true
private theorem pExtraF2B9X10101 : Done test (-1) uExtraF2B9X10101 := ⟨by decide +kernel⟩
private theorem pExtraF2B9X1010 : Done test (-1) uExtraF2B9X1010 :=
  Done.join (x := uExtraF2B9X1010) (by decide +kernel) pExtraF2B9X10100 pExtraF2B9X10101
private def uExtraF2B9X1011 := uExtraF2B9X101.child true
private theorem pExtraF2B9X1011 : Done test (-1) uExtraF2B9X1011 := ⟨by decide +kernel⟩
private theorem pExtraF2B9X101 : Done test (-1) uExtraF2B9X101 :=
  Done.join (x := uExtraF2B9X101) (by decide +kernel) pExtraF2B9X1010 pExtraF2B9X1011
private theorem pExtraF2B9X10 : Done test (-1) uExtraF2B9X10 :=
  Done.join (x := uExtraF2B9X10) (by decide +kernel) pExtraF2B9X100 pExtraF2B9X101
private def uExtraF2B9X11 := uExtraF2B9X1.child true
private def uExtraF2B9X110 := uExtraF2B9X11.child false
private def uExtraF2B9X1100 := uExtraF2B9X110.child false
private def uExtraF2B9X11000 := uExtraF2B9X1100.child false
private def uExtraF2B9X110000 := uExtraF2B9X11000.child false
private theorem pExtraF2B9X110000 : Done test (-1) uExtraF2B9X110000 := ⟨by decide +kernel⟩
private def uExtraF2B9X110001 := uExtraF2B9X11000.child true
private def uExtraF2B9X1100010 := uExtraF2B9X110001.child false
private theorem pExtraF2B9X1100010 : Done test (-1) uExtraF2B9X1100010 := ⟨by decide +kernel⟩
private def uExtraF2B9X1100011 := uExtraF2B9X110001.child true
private theorem pExtraF2B9X1100011 : Done test (-1) uExtraF2B9X1100011 := ⟨by decide +kernel⟩
private theorem pExtraF2B9X110001 : Done test (-1) uExtraF2B9X110001 :=
  Done.join (x := uExtraF2B9X110001) (by decide +kernel) pExtraF2B9X1100010 pExtraF2B9X1100011
private theorem pExtraF2B9X11000 : Done test (-1) uExtraF2B9X11000 :=
  Done.join (x := uExtraF2B9X11000) (by decide +kernel) pExtraF2B9X110000 pExtraF2B9X110001
private def uExtraF2B9X11001 := uExtraF2B9X1100.child true
private def uExtraF2B9X110010 := uExtraF2B9X11001.child false
private def uExtraF2B9X1100100 := uExtraF2B9X110010.child false
private theorem pExtraF2B9X1100100 : Done test (-1) uExtraF2B9X1100100 := ⟨by decide +kernel⟩
private def uExtraF2B9X1100101 := uExtraF2B9X110010.child true
private theorem pExtraF2B9X1100101 : Done test (-1) uExtraF2B9X1100101 := ⟨by decide +kernel⟩
private theorem pExtraF2B9X110010 : Done test (-1) uExtraF2B9X110010 :=
  Done.join (x := uExtraF2B9X110010) (by decide +kernel) pExtraF2B9X1100100 pExtraF2B9X1100101
private def uExtraF2B9X110011 := uExtraF2B9X11001.child true
private def uExtraF2B9X1100110 := uExtraF2B9X110011.child false
private theorem pExtraF2B9X1100110 : Done test (-1) uExtraF2B9X1100110 := ⟨by decide +kernel⟩
private def uExtraF2B9X1100111 := uExtraF2B9X110011.child true
private theorem pExtraF2B9X1100111 : Done test (-1) uExtraF2B9X1100111 := ⟨by decide +kernel⟩
private theorem pExtraF2B9X110011 : Done test (-1) uExtraF2B9X110011 :=
  Done.join (x := uExtraF2B9X110011) (by decide +kernel) pExtraF2B9X1100110 pExtraF2B9X1100111
private theorem pExtraF2B9X11001 : Done test (-1) uExtraF2B9X11001 :=
  Done.join (x := uExtraF2B9X11001) (by decide +kernel) pExtraF2B9X110010 pExtraF2B9X110011
private theorem pExtraF2B9X1100 : Done test (-1) uExtraF2B9X1100 :=
  Done.join (x := uExtraF2B9X1100) (by decide +kernel) pExtraF2B9X11000 pExtraF2B9X11001
private def uExtraF2B9X1101 := uExtraF2B9X110.child true
private theorem pExtraF2B9X1101 : Done test (-1) uExtraF2B9X1101 := ⟨by decide +kernel⟩
private theorem pExtraF2B9X110 : Done test (-1) uExtraF2B9X110 :=
  Done.join (x := uExtraF2B9X110) (by decide +kernel) pExtraF2B9X1100 pExtraF2B9X1101
private def uExtraF2B9X111 := uExtraF2B9X11.child true
private def uExtraF2B9X1110 := uExtraF2B9X111.child false
private def uExtraF2B9X11100 := uExtraF2B9X1110.child false
private def uExtraF2B9X111000 := uExtraF2B9X11100.child false
private theorem pExtraF2B9X111000 : Done test (-1) uExtraF2B9X111000 := ⟨by decide +kernel⟩
private def uExtraF2B9X111001 := uExtraF2B9X11100.child true
private def uExtraF2B9X1110010 := uExtraF2B9X111001.child false
private theorem pExtraF2B9X1110010 : Done test (-1) uExtraF2B9X1110010 := ⟨by decide +kernel⟩
private def uExtraF2B9X1110011 := uExtraF2B9X111001.child true
private theorem pExtraF2B9X1110011 : Done test (-1) uExtraF2B9X1110011 := ⟨by decide +kernel⟩
private theorem pExtraF2B9X111001 : Done test (-1) uExtraF2B9X111001 :=
  Done.join (x := uExtraF2B9X111001) (by decide +kernel) pExtraF2B9X1110010 pExtraF2B9X1110011
private theorem pExtraF2B9X11100 : Done test (-1) uExtraF2B9X11100 :=
  Done.join (x := uExtraF2B9X11100) (by decide +kernel) pExtraF2B9X111000 pExtraF2B9X111001
private def uExtraF2B9X11101 := uExtraF2B9X1110.child true
private def uExtraF2B9X111010 := uExtraF2B9X11101.child false
private def uExtraF2B9X1110100 := uExtraF2B9X111010.child false
private theorem pExtraF2B9X1110100 : Done test (-1) uExtraF2B9X1110100 := ⟨by decide +kernel⟩
private def uExtraF2B9X1110101 := uExtraF2B9X111010.child true
private theorem pExtraF2B9X1110101 : Done test (-1) uExtraF2B9X1110101 := ⟨by decide +kernel⟩
private theorem pExtraF2B9X111010 : Done test (-1) uExtraF2B9X111010 :=
  Done.join (x := uExtraF2B9X111010) (by decide +kernel) pExtraF2B9X1110100 pExtraF2B9X1110101
private def uExtraF2B9X111011 := uExtraF2B9X11101.child true
private def uExtraF2B9X1110110 := uExtraF2B9X111011.child false
private theorem pExtraF2B9X1110110 : Done test (-1) uExtraF2B9X1110110 := ⟨by decide +kernel⟩
private def uExtraF2B9X1110111 := uExtraF2B9X111011.child true
private def uExtraF2B9X11101110 := uExtraF2B9X1110111.child false
private theorem pExtraF2B9X11101110 : Done test (-1) uExtraF2B9X11101110 := ⟨by decide +kernel⟩
private def uExtraF2B9X11101111 := uExtraF2B9X1110111.child true
private theorem pExtraF2B9X11101111 : Done test (-1) uExtraF2B9X11101111 := ⟨by decide +kernel⟩
private theorem pExtraF2B9X1110111 : Done test (-1) uExtraF2B9X1110111 :=
  Done.join (x := uExtraF2B9X1110111) (by decide +kernel) pExtraF2B9X11101110 pExtraF2B9X11101111
private theorem pExtraF2B9X111011 : Done test (-1) uExtraF2B9X111011 :=
  Done.join (x := uExtraF2B9X111011) (by decide +kernel) pExtraF2B9X1110110 pExtraF2B9X1110111
private theorem pExtraF2B9X11101 : Done test (-1) uExtraF2B9X11101 :=
  Done.join (x := uExtraF2B9X11101) (by decide +kernel) pExtraF2B9X111010 pExtraF2B9X111011
private theorem pExtraF2B9X1110 : Done test (-1) uExtraF2B9X1110 :=
  Done.join (x := uExtraF2B9X1110) (by decide +kernel) pExtraF2B9X11100 pExtraF2B9X11101
private def uExtraF2B9X1111 := uExtraF2B9X111.child true
private theorem pExtraF2B9X1111 : Done test (-1) uExtraF2B9X1111 := ⟨by decide +kernel⟩
private theorem pExtraF2B9X111 : Done test (-1) uExtraF2B9X111 :=
  Done.join (x := uExtraF2B9X111) (by decide +kernel) pExtraF2B9X1110 pExtraF2B9X1111
private theorem pExtraF2B9X11 : Done test (-1) uExtraF2B9X11 :=
  Done.join (x := uExtraF2B9X11) (by decide +kernel) pExtraF2B9X110 pExtraF2B9X111
private theorem pExtraF2B9X1 : Done test (-1) uExtraF2B9X1 :=
  Done.join (x := uExtraF2B9X1) (by decide +kernel) pExtraF2B9X10 pExtraF2B9X11
private theorem pExtraF2B9X : Done test (-1) uExtraF2B9X :=
  Done.join (x := uExtraF2B9X) (by decide +kernel) pExtraF2B9X0 pExtraF2B9X1

theorem ExtraF2B9 : Done test (-1) ((Job.root corner2).follow [false, false, true, true, false, false, true]) := pExtraF2B9X
#print axioms FivePairs.ExtraFaces.ExtraF2B9

end FivePairs.ExtraFaces
