module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B18X := ((Job.root corner2).follow [false, false, true, true, true, false, false, true, true, true, false])
private def uExtraF2B18X0 := uExtraF2B18X.child false
private def uExtraF2B18X00 := uExtraF2B18X0.child false
private theorem pExtraF2B18X00 : Done test (-1) uExtraF2B18X00 := ⟨by decide +kernel⟩
private def uExtraF2B18X01 := uExtraF2B18X0.child true
private theorem pExtraF2B18X01 : Done test (-1) uExtraF2B18X01 := ⟨by decide +kernel⟩
private theorem pExtraF2B18X0 : Done test (-1) uExtraF2B18X0 :=
  Done.join (x := uExtraF2B18X0) (by decide +kernel) pExtraF2B18X00 pExtraF2B18X01
private def uExtraF2B18X1 := uExtraF2B18X.child true
private def uExtraF2B18X10 := uExtraF2B18X1.child false
private def uExtraF2B18X100 := uExtraF2B18X10.child false
private def uExtraF2B18X1000 := uExtraF2B18X100.child false
private def uExtraF2B18X10000 := uExtraF2B18X1000.child false
private theorem pExtraF2B18X10000 : Done test (-1) uExtraF2B18X10000 := ⟨by decide +kernel⟩
private def uExtraF2B18X10001 := uExtraF2B18X1000.child true
private def uExtraF2B18X100010 := uExtraF2B18X10001.child false
private theorem pExtraF2B18X100010 : Done test (-1) uExtraF2B18X100010 := ⟨by decide +kernel⟩
private def uExtraF2B18X100011 := uExtraF2B18X10001.child true
private theorem pExtraF2B18X100011 : Done test (-1) uExtraF2B18X100011 := ⟨by decide +kernel⟩
private theorem pExtraF2B18X10001 : Done test (-1) uExtraF2B18X10001 :=
  Done.join (x := uExtraF2B18X10001) (by decide +kernel) pExtraF2B18X100010 pExtraF2B18X100011
private theorem pExtraF2B18X1000 : Done test (-1) uExtraF2B18X1000 :=
  Done.join (x := uExtraF2B18X1000) (by decide +kernel) pExtraF2B18X10000 pExtraF2B18X10001
private def uExtraF2B18X1001 := uExtraF2B18X100.child true
private def uExtraF2B18X10010 := uExtraF2B18X1001.child false
private theorem pExtraF2B18X10010 : Done test (-1) uExtraF2B18X10010 := ⟨by decide +kernel⟩
private def uExtraF2B18X10011 := uExtraF2B18X1001.child true
private def uExtraF2B18X100110 := uExtraF2B18X10011.child false
private def uExtraF2B18X1001100 := uExtraF2B18X100110.child false
private theorem pExtraF2B18X1001100 : Done test (-1) uExtraF2B18X1001100 := ⟨by decide +kernel⟩
private def uExtraF2B18X1001101 := uExtraF2B18X100110.child true
private theorem pExtraF2B18X1001101 : Done test (-1) uExtraF2B18X1001101 := ⟨by decide +kernel⟩
private theorem pExtraF2B18X100110 : Done test (-1) uExtraF2B18X100110 :=
  Done.join (x := uExtraF2B18X100110) (by decide +kernel) pExtraF2B18X1001100 pExtraF2B18X1001101
private def uExtraF2B18X100111 := uExtraF2B18X10011.child true
private def uExtraF2B18X1001110 := uExtraF2B18X100111.child false
private theorem pExtraF2B18X1001110 : Done test (-1) uExtraF2B18X1001110 := ⟨by decide +kernel⟩
private def uExtraF2B18X1001111 := uExtraF2B18X100111.child true
private theorem pExtraF2B18X1001111 : Done test (-1) uExtraF2B18X1001111 := ⟨by decide +kernel⟩
private theorem pExtraF2B18X100111 : Done test (-1) uExtraF2B18X100111 :=
  Done.join (x := uExtraF2B18X100111) (by decide +kernel) pExtraF2B18X1001110 pExtraF2B18X1001111
private theorem pExtraF2B18X10011 : Done test (-1) uExtraF2B18X10011 :=
  Done.join (x := uExtraF2B18X10011) (by decide +kernel) pExtraF2B18X100110 pExtraF2B18X100111
private theorem pExtraF2B18X1001 : Done test (-1) uExtraF2B18X1001 :=
  Done.join (x := uExtraF2B18X1001) (by decide +kernel) pExtraF2B18X10010 pExtraF2B18X10011
private theorem pExtraF2B18X100 : Done test (-1) uExtraF2B18X100 :=
  Done.join (x := uExtraF2B18X100) (by decide +kernel) pExtraF2B18X1000 pExtraF2B18X1001
private def uExtraF2B18X101 := uExtraF2B18X10.child true
private def uExtraF2B18X1010 := uExtraF2B18X101.child false
private def uExtraF2B18X10100 := uExtraF2B18X1010.child false
private theorem pExtraF2B18X10100 : Done test (-1) uExtraF2B18X10100 := ⟨by decide +kernel⟩
private def uExtraF2B18X10101 := uExtraF2B18X1010.child true
private def uExtraF2B18X101010 := uExtraF2B18X10101.child false
private theorem pExtraF2B18X101010 : Done test (-1) uExtraF2B18X101010 := ⟨by decide +kernel⟩
private def uExtraF2B18X101011 := uExtraF2B18X10101.child true
private theorem pExtraF2B18X101011 : Done test (-1) uExtraF2B18X101011 := ⟨by decide +kernel⟩
private theorem pExtraF2B18X10101 : Done test (-1) uExtraF2B18X10101 :=
  Done.join (x := uExtraF2B18X10101) (by decide +kernel) pExtraF2B18X101010 pExtraF2B18X101011
private theorem pExtraF2B18X1010 : Done test (-1) uExtraF2B18X1010 :=
  Done.join (x := uExtraF2B18X1010) (by decide +kernel) pExtraF2B18X10100 pExtraF2B18X10101
private def uExtraF2B18X1011 := uExtraF2B18X101.child true
private def uExtraF2B18X10110 := uExtraF2B18X1011.child false
private theorem pExtraF2B18X10110 : Done test (-1) uExtraF2B18X10110 := ⟨by decide +kernel⟩
private def uExtraF2B18X10111 := uExtraF2B18X1011.child true
private def uExtraF2B18X101110 := uExtraF2B18X10111.child false
private def uExtraF2B18X1011100 := uExtraF2B18X101110.child false
private theorem pExtraF2B18X1011100 : Done test (-1) uExtraF2B18X1011100 := ⟨by decide +kernel⟩
private def uExtraF2B18X1011101 := uExtraF2B18X101110.child true
private theorem pExtraF2B18X1011101 : Done test (-1) uExtraF2B18X1011101 := ⟨by decide +kernel⟩
private theorem pExtraF2B18X101110 : Done test (-1) uExtraF2B18X101110 :=
  Done.join (x := uExtraF2B18X101110) (by decide +kernel) pExtraF2B18X1011100 pExtraF2B18X1011101
private def uExtraF2B18X101111 := uExtraF2B18X10111.child true
private def uExtraF2B18X1011110 := uExtraF2B18X101111.child false
private theorem pExtraF2B18X1011110 : Done test (-1) uExtraF2B18X1011110 := ⟨by decide +kernel⟩
private def uExtraF2B18X1011111 := uExtraF2B18X101111.child true
private theorem pExtraF2B18X1011111 : Done test (-1) uExtraF2B18X1011111 := ⟨by decide +kernel⟩
private theorem pExtraF2B18X101111 : Done test (-1) uExtraF2B18X101111 :=
  Done.join (x := uExtraF2B18X101111) (by decide +kernel) pExtraF2B18X1011110 pExtraF2B18X1011111
private theorem pExtraF2B18X10111 : Done test (-1) uExtraF2B18X10111 :=
  Done.join (x := uExtraF2B18X10111) (by decide +kernel) pExtraF2B18X101110 pExtraF2B18X101111
private theorem pExtraF2B18X1011 : Done test (-1) uExtraF2B18X1011 :=
  Done.join (x := uExtraF2B18X1011) (by decide +kernel) pExtraF2B18X10110 pExtraF2B18X10111
private theorem pExtraF2B18X101 : Done test (-1) uExtraF2B18X101 :=
  Done.join (x := uExtraF2B18X101) (by decide +kernel) pExtraF2B18X1010 pExtraF2B18X1011
private theorem pExtraF2B18X10 : Done test (-1) uExtraF2B18X10 :=
  Done.join (x := uExtraF2B18X10) (by decide +kernel) pExtraF2B18X100 pExtraF2B18X101
private def uExtraF2B18X11 := uExtraF2B18X1.child true
private def uExtraF2B18X110 := uExtraF2B18X11.child false
private def uExtraF2B18X1100 := uExtraF2B18X110.child false
private theorem pExtraF2B18X1100 : Done test (-1) uExtraF2B18X1100 := ⟨by decide +kernel⟩
private def uExtraF2B18X1101 := uExtraF2B18X110.child true
private def uExtraF2B18X11010 := uExtraF2B18X1101.child false
private theorem pExtraF2B18X11010 : Done test (-1) uExtraF2B18X11010 := ⟨by decide +kernel⟩
private def uExtraF2B18X11011 := uExtraF2B18X1101.child true
private def uExtraF2B18X110110 := uExtraF2B18X11011.child false
private theorem pExtraF2B18X110110 : Done test (-1) uExtraF2B18X110110 := ⟨by decide +kernel⟩
private def uExtraF2B18X110111 := uExtraF2B18X11011.child true
private theorem pExtraF2B18X110111 : Done test (-1) uExtraF2B18X110111 := ⟨by decide +kernel⟩
private theorem pExtraF2B18X11011 : Done test (-1) uExtraF2B18X11011 :=
  Done.join (x := uExtraF2B18X11011) (by decide +kernel) pExtraF2B18X110110 pExtraF2B18X110111
private theorem pExtraF2B18X1101 : Done test (-1) uExtraF2B18X1101 :=
  Done.join (x := uExtraF2B18X1101) (by decide +kernel) pExtraF2B18X11010 pExtraF2B18X11011
private theorem pExtraF2B18X110 : Done test (-1) uExtraF2B18X110 :=
  Done.join (x := uExtraF2B18X110) (by decide +kernel) pExtraF2B18X1100 pExtraF2B18X1101
private def uExtraF2B18X111 := uExtraF2B18X11.child true
private def uExtraF2B18X1110 := uExtraF2B18X111.child false
private theorem pExtraF2B18X1110 : Done test (-1) uExtraF2B18X1110 := ⟨by decide +kernel⟩
private def uExtraF2B18X1111 := uExtraF2B18X111.child true
private def uExtraF2B18X11110 := uExtraF2B18X1111.child false
private theorem pExtraF2B18X11110 : Done test (-1) uExtraF2B18X11110 := ⟨by decide +kernel⟩
private def uExtraF2B18X11111 := uExtraF2B18X1111.child true
private theorem pExtraF2B18X11111 : Done test (-1) uExtraF2B18X11111 := ⟨by decide +kernel⟩
private theorem pExtraF2B18X1111 : Done test (-1) uExtraF2B18X1111 :=
  Done.join (x := uExtraF2B18X1111) (by decide +kernel) pExtraF2B18X11110 pExtraF2B18X11111
private theorem pExtraF2B18X111 : Done test (-1) uExtraF2B18X111 :=
  Done.join (x := uExtraF2B18X111) (by decide +kernel) pExtraF2B18X1110 pExtraF2B18X1111
private theorem pExtraF2B18X11 : Done test (-1) uExtraF2B18X11 :=
  Done.join (x := uExtraF2B18X11) (by decide +kernel) pExtraF2B18X110 pExtraF2B18X111
private theorem pExtraF2B18X1 : Done test (-1) uExtraF2B18X1 :=
  Done.join (x := uExtraF2B18X1) (by decide +kernel) pExtraF2B18X10 pExtraF2B18X11
private theorem pExtraF2B18X : Done test (-1) uExtraF2B18X :=
  Done.join (x := uExtraF2B18X) (by decide +kernel) pExtraF2B18X0 pExtraF2B18X1

theorem ExtraF2B18 : Done test (-1) ((Job.root corner2).follow [false, false, true, true, true, false, false, true, true, true, false]) := pExtraF2B18X
#print axioms FivePairs.ExtraFaces.ExtraF2B18

end FivePairs.ExtraFaces
