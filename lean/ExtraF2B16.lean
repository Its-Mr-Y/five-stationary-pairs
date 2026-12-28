module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B16X := ((Job.root corner2).follow [false, false, true, true, true, false, false, true, true, false, false])
private def uExtraF2B16X0 := uExtraF2B16X.child false
private def uExtraF2B16X00 := uExtraF2B16X0.child false
private theorem pExtraF2B16X00 : Done test (-1) uExtraF2B16X00 := ⟨by decide +kernel⟩
private def uExtraF2B16X01 := uExtraF2B16X0.child true
private theorem pExtraF2B16X01 : Done test (-1) uExtraF2B16X01 := ⟨by decide +kernel⟩
private theorem pExtraF2B16X0 : Done test (-1) uExtraF2B16X0 :=
  Done.join (x := uExtraF2B16X0) (by decide +kernel) pExtraF2B16X00 pExtraF2B16X01
private def uExtraF2B16X1 := uExtraF2B16X.child true
private def uExtraF2B16X10 := uExtraF2B16X1.child false
private def uExtraF2B16X100 := uExtraF2B16X10.child false
private def uExtraF2B16X1000 := uExtraF2B16X100.child false
private def uExtraF2B16X10000 := uExtraF2B16X1000.child false
private theorem pExtraF2B16X10000 : Done test (-1) uExtraF2B16X10000 := ⟨by decide +kernel⟩
private def uExtraF2B16X10001 := uExtraF2B16X1000.child true
private def uExtraF2B16X100010 := uExtraF2B16X10001.child false
private theorem pExtraF2B16X100010 : Done test (-1) uExtraF2B16X100010 := ⟨by decide +kernel⟩
private def uExtraF2B16X100011 := uExtraF2B16X10001.child true
private theorem pExtraF2B16X100011 : Done test (-1) uExtraF2B16X100011 := ⟨by decide +kernel⟩
private theorem pExtraF2B16X10001 : Done test (-1) uExtraF2B16X10001 :=
  Done.join (x := uExtraF2B16X10001) (by decide +kernel) pExtraF2B16X100010 pExtraF2B16X100011
private theorem pExtraF2B16X1000 : Done test (-1) uExtraF2B16X1000 :=
  Done.join (x := uExtraF2B16X1000) (by decide +kernel) pExtraF2B16X10000 pExtraF2B16X10001
private def uExtraF2B16X1001 := uExtraF2B16X100.child true
private def uExtraF2B16X10010 := uExtraF2B16X1001.child false
private theorem pExtraF2B16X10010 : Done test (-1) uExtraF2B16X10010 := ⟨by decide +kernel⟩
private def uExtraF2B16X10011 := uExtraF2B16X1001.child true
private def uExtraF2B16X100110 := uExtraF2B16X10011.child false
private def uExtraF2B16X1001100 := uExtraF2B16X100110.child false
private theorem pExtraF2B16X1001100 : Done test (-1) uExtraF2B16X1001100 := ⟨by decide +kernel⟩
private def uExtraF2B16X1001101 := uExtraF2B16X100110.child true
private theorem pExtraF2B16X1001101 : Done test (-1) uExtraF2B16X1001101 := ⟨by decide +kernel⟩
private theorem pExtraF2B16X100110 : Done test (-1) uExtraF2B16X100110 :=
  Done.join (x := uExtraF2B16X100110) (by decide +kernel) pExtraF2B16X1001100 pExtraF2B16X1001101
private def uExtraF2B16X100111 := uExtraF2B16X10011.child true
private def uExtraF2B16X1001110 := uExtraF2B16X100111.child false
private theorem pExtraF2B16X1001110 : Done test (-1) uExtraF2B16X1001110 := ⟨by decide +kernel⟩
private def uExtraF2B16X1001111 := uExtraF2B16X100111.child true
private theorem pExtraF2B16X1001111 : Done test (-1) uExtraF2B16X1001111 := ⟨by decide +kernel⟩
private theorem pExtraF2B16X100111 : Done test (-1) uExtraF2B16X100111 :=
  Done.join (x := uExtraF2B16X100111) (by decide +kernel) pExtraF2B16X1001110 pExtraF2B16X1001111
private theorem pExtraF2B16X10011 : Done test (-1) uExtraF2B16X10011 :=
  Done.join (x := uExtraF2B16X10011) (by decide +kernel) pExtraF2B16X100110 pExtraF2B16X100111
private theorem pExtraF2B16X1001 : Done test (-1) uExtraF2B16X1001 :=
  Done.join (x := uExtraF2B16X1001) (by decide +kernel) pExtraF2B16X10010 pExtraF2B16X10011
private theorem pExtraF2B16X100 : Done test (-1) uExtraF2B16X100 :=
  Done.join (x := uExtraF2B16X100) (by decide +kernel) pExtraF2B16X1000 pExtraF2B16X1001
private def uExtraF2B16X101 := uExtraF2B16X10.child true
private def uExtraF2B16X1010 := uExtraF2B16X101.child false
private def uExtraF2B16X10100 := uExtraF2B16X1010.child false
private theorem pExtraF2B16X10100 : Done test (-1) uExtraF2B16X10100 := ⟨by decide +kernel⟩
private def uExtraF2B16X10101 := uExtraF2B16X1010.child true
private def uExtraF2B16X101010 := uExtraF2B16X10101.child false
private theorem pExtraF2B16X101010 : Done test (-1) uExtraF2B16X101010 := ⟨by decide +kernel⟩
private def uExtraF2B16X101011 := uExtraF2B16X10101.child true
private theorem pExtraF2B16X101011 : Done test (-1) uExtraF2B16X101011 := ⟨by decide +kernel⟩
private theorem pExtraF2B16X10101 : Done test (-1) uExtraF2B16X10101 :=
  Done.join (x := uExtraF2B16X10101) (by decide +kernel) pExtraF2B16X101010 pExtraF2B16X101011
private theorem pExtraF2B16X1010 : Done test (-1) uExtraF2B16X1010 :=
  Done.join (x := uExtraF2B16X1010) (by decide +kernel) pExtraF2B16X10100 pExtraF2B16X10101
private def uExtraF2B16X1011 := uExtraF2B16X101.child true
private def uExtraF2B16X10110 := uExtraF2B16X1011.child false
private theorem pExtraF2B16X10110 : Done test (-1) uExtraF2B16X10110 := ⟨by decide +kernel⟩
private def uExtraF2B16X10111 := uExtraF2B16X1011.child true
private def uExtraF2B16X101110 := uExtraF2B16X10111.child false
private def uExtraF2B16X1011100 := uExtraF2B16X101110.child false
private theorem pExtraF2B16X1011100 : Done test (-1) uExtraF2B16X1011100 := ⟨by decide +kernel⟩
private def uExtraF2B16X1011101 := uExtraF2B16X101110.child true
private theorem pExtraF2B16X1011101 : Done test (-1) uExtraF2B16X1011101 := ⟨by decide +kernel⟩
private theorem pExtraF2B16X101110 : Done test (-1) uExtraF2B16X101110 :=
  Done.join (x := uExtraF2B16X101110) (by decide +kernel) pExtraF2B16X1011100 pExtraF2B16X1011101
private def uExtraF2B16X101111 := uExtraF2B16X10111.child true
private def uExtraF2B16X1011110 := uExtraF2B16X101111.child false
private theorem pExtraF2B16X1011110 : Done test (-1) uExtraF2B16X1011110 := ⟨by decide +kernel⟩
private def uExtraF2B16X1011111 := uExtraF2B16X101111.child true
private theorem pExtraF2B16X1011111 : Done test (-1) uExtraF2B16X1011111 := ⟨by decide +kernel⟩
private theorem pExtraF2B16X101111 : Done test (-1) uExtraF2B16X101111 :=
  Done.join (x := uExtraF2B16X101111) (by decide +kernel) pExtraF2B16X1011110 pExtraF2B16X1011111
private theorem pExtraF2B16X10111 : Done test (-1) uExtraF2B16X10111 :=
  Done.join (x := uExtraF2B16X10111) (by decide +kernel) pExtraF2B16X101110 pExtraF2B16X101111
private theorem pExtraF2B16X1011 : Done test (-1) uExtraF2B16X1011 :=
  Done.join (x := uExtraF2B16X1011) (by decide +kernel) pExtraF2B16X10110 pExtraF2B16X10111
private theorem pExtraF2B16X101 : Done test (-1) uExtraF2B16X101 :=
  Done.join (x := uExtraF2B16X101) (by decide +kernel) pExtraF2B16X1010 pExtraF2B16X1011
private theorem pExtraF2B16X10 : Done test (-1) uExtraF2B16X10 :=
  Done.join (x := uExtraF2B16X10) (by decide +kernel) pExtraF2B16X100 pExtraF2B16X101
private def uExtraF2B16X11 := uExtraF2B16X1.child true
private def uExtraF2B16X110 := uExtraF2B16X11.child false
private def uExtraF2B16X1100 := uExtraF2B16X110.child false
private theorem pExtraF2B16X1100 : Done test (-1) uExtraF2B16X1100 := ⟨by decide +kernel⟩
private def uExtraF2B16X1101 := uExtraF2B16X110.child true
private def uExtraF2B16X11010 := uExtraF2B16X1101.child false
private theorem pExtraF2B16X11010 : Done test (-1) uExtraF2B16X11010 := ⟨by decide +kernel⟩
private def uExtraF2B16X11011 := uExtraF2B16X1101.child true
private def uExtraF2B16X110110 := uExtraF2B16X11011.child false
private theorem pExtraF2B16X110110 : Done test (-1) uExtraF2B16X110110 := ⟨by decide +kernel⟩
private def uExtraF2B16X110111 := uExtraF2B16X11011.child true
private theorem pExtraF2B16X110111 : Done test (-1) uExtraF2B16X110111 := ⟨by decide +kernel⟩
private theorem pExtraF2B16X11011 : Done test (-1) uExtraF2B16X11011 :=
  Done.join (x := uExtraF2B16X11011) (by decide +kernel) pExtraF2B16X110110 pExtraF2B16X110111
private theorem pExtraF2B16X1101 : Done test (-1) uExtraF2B16X1101 :=
  Done.join (x := uExtraF2B16X1101) (by decide +kernel) pExtraF2B16X11010 pExtraF2B16X11011
private theorem pExtraF2B16X110 : Done test (-1) uExtraF2B16X110 :=
  Done.join (x := uExtraF2B16X110) (by decide +kernel) pExtraF2B16X1100 pExtraF2B16X1101
private def uExtraF2B16X111 := uExtraF2B16X11.child true
private def uExtraF2B16X1110 := uExtraF2B16X111.child false
private theorem pExtraF2B16X1110 : Done test (-1) uExtraF2B16X1110 := ⟨by decide +kernel⟩
private def uExtraF2B16X1111 := uExtraF2B16X111.child true
private def uExtraF2B16X11110 := uExtraF2B16X1111.child false
private theorem pExtraF2B16X11110 : Done test (-1) uExtraF2B16X11110 := ⟨by decide +kernel⟩
private def uExtraF2B16X11111 := uExtraF2B16X1111.child true
private def uExtraF2B16X111110 := uExtraF2B16X11111.child false
private theorem pExtraF2B16X111110 : Done test (-1) uExtraF2B16X111110 := ⟨by decide +kernel⟩
private def uExtraF2B16X111111 := uExtraF2B16X11111.child true
private theorem pExtraF2B16X111111 : Done test (-1) uExtraF2B16X111111 := ⟨by decide +kernel⟩
private theorem pExtraF2B16X11111 : Done test (-1) uExtraF2B16X11111 :=
  Done.join (x := uExtraF2B16X11111) (by decide +kernel) pExtraF2B16X111110 pExtraF2B16X111111
private theorem pExtraF2B16X1111 : Done test (-1) uExtraF2B16X1111 :=
  Done.join (x := uExtraF2B16X1111) (by decide +kernel) pExtraF2B16X11110 pExtraF2B16X11111
private theorem pExtraF2B16X111 : Done test (-1) uExtraF2B16X111 :=
  Done.join (x := uExtraF2B16X111) (by decide +kernel) pExtraF2B16X1110 pExtraF2B16X1111
private theorem pExtraF2B16X11 : Done test (-1) uExtraF2B16X11 :=
  Done.join (x := uExtraF2B16X11) (by decide +kernel) pExtraF2B16X110 pExtraF2B16X111
private theorem pExtraF2B16X1 : Done test (-1) uExtraF2B16X1 :=
  Done.join (x := uExtraF2B16X1) (by decide +kernel) pExtraF2B16X10 pExtraF2B16X11
private theorem pExtraF2B16X : Done test (-1) uExtraF2B16X :=
  Done.join (x := uExtraF2B16X) (by decide +kernel) pExtraF2B16X0 pExtraF2B16X1

theorem ExtraF2B16 : Done test (-1) ((Job.root corner2).follow [false, false, true, true, true, false, false, true, true, false, false]) := pExtraF2B16X
#print axioms FivePairs.ExtraFaces.ExtraF2B16

end FivePairs.ExtraFaces
