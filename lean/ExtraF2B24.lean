module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B24X := ((Job.root corner2).follow [false, false, true, true, true, true, false, true, true, false, false])
private def uExtraF2B24X0 := uExtraF2B24X.child false
private def uExtraF2B24X00 := uExtraF2B24X0.child false
private theorem pExtraF2B24X00 : Done test (-1) uExtraF2B24X00 := ⟨by decide +kernel⟩
private def uExtraF2B24X01 := uExtraF2B24X0.child true
private theorem pExtraF2B24X01 : Done test (-1) uExtraF2B24X01 := ⟨by decide +kernel⟩
private theorem pExtraF2B24X0 : Done test (-1) uExtraF2B24X0 :=
  Done.join (x := uExtraF2B24X0) (by decide +kernel) pExtraF2B24X00 pExtraF2B24X01
private def uExtraF2B24X1 := uExtraF2B24X.child true
private def uExtraF2B24X10 := uExtraF2B24X1.child false
private def uExtraF2B24X100 := uExtraF2B24X10.child false
private def uExtraF2B24X1000 := uExtraF2B24X100.child false
private def uExtraF2B24X10000 := uExtraF2B24X1000.child false
private theorem pExtraF2B24X10000 : Done test (-1) uExtraF2B24X10000 := ⟨by decide +kernel⟩
private def uExtraF2B24X10001 := uExtraF2B24X1000.child true
private theorem pExtraF2B24X10001 : Done test (-1) uExtraF2B24X10001 := ⟨by decide +kernel⟩
private theorem pExtraF2B24X1000 : Done test (-1) uExtraF2B24X1000 :=
  Done.join (x := uExtraF2B24X1000) (by decide +kernel) pExtraF2B24X10000 pExtraF2B24X10001
private def uExtraF2B24X1001 := uExtraF2B24X100.child true
private def uExtraF2B24X10010 := uExtraF2B24X1001.child false
private theorem pExtraF2B24X10010 : Done test (-1) uExtraF2B24X10010 := ⟨by decide +kernel⟩
private def uExtraF2B24X10011 := uExtraF2B24X1001.child true
private def uExtraF2B24X100110 := uExtraF2B24X10011.child false
private def uExtraF2B24X1001100 := uExtraF2B24X100110.child false
private theorem pExtraF2B24X1001100 : Done test (-1) uExtraF2B24X1001100 := ⟨by decide +kernel⟩
private def uExtraF2B24X1001101 := uExtraF2B24X100110.child true
private theorem pExtraF2B24X1001101 : Done test (-1) uExtraF2B24X1001101 := ⟨by decide +kernel⟩
private theorem pExtraF2B24X100110 : Done test (-1) uExtraF2B24X100110 :=
  Done.join (x := uExtraF2B24X100110) (by decide +kernel) pExtraF2B24X1001100 pExtraF2B24X1001101
private def uExtraF2B24X100111 := uExtraF2B24X10011.child true
private theorem pExtraF2B24X100111 : Done test (-1) uExtraF2B24X100111 := ⟨by decide +kernel⟩
private theorem pExtraF2B24X10011 : Done test (-1) uExtraF2B24X10011 :=
  Done.join (x := uExtraF2B24X10011) (by decide +kernel) pExtraF2B24X100110 pExtraF2B24X100111
private theorem pExtraF2B24X1001 : Done test (-1) uExtraF2B24X1001 :=
  Done.join (x := uExtraF2B24X1001) (by decide +kernel) pExtraF2B24X10010 pExtraF2B24X10011
private theorem pExtraF2B24X100 : Done test (-1) uExtraF2B24X100 :=
  Done.join (x := uExtraF2B24X100) (by decide +kernel) pExtraF2B24X1000 pExtraF2B24X1001
private def uExtraF2B24X101 := uExtraF2B24X10.child true
private def uExtraF2B24X1010 := uExtraF2B24X101.child false
private def uExtraF2B24X10100 := uExtraF2B24X1010.child false
private theorem pExtraF2B24X10100 : Done test (-1) uExtraF2B24X10100 := ⟨by decide +kernel⟩
private def uExtraF2B24X10101 := uExtraF2B24X1010.child true
private theorem pExtraF2B24X10101 : Done test (-1) uExtraF2B24X10101 := ⟨by decide +kernel⟩
private theorem pExtraF2B24X1010 : Done test (-1) uExtraF2B24X1010 :=
  Done.join (x := uExtraF2B24X1010) (by decide +kernel) pExtraF2B24X10100 pExtraF2B24X10101
private def uExtraF2B24X1011 := uExtraF2B24X101.child true
private def uExtraF2B24X10110 := uExtraF2B24X1011.child false
private theorem pExtraF2B24X10110 : Done test (-1) uExtraF2B24X10110 := ⟨by decide +kernel⟩
private def uExtraF2B24X10111 := uExtraF2B24X1011.child true
private def uExtraF2B24X101110 := uExtraF2B24X10111.child false
private theorem pExtraF2B24X101110 : Done test (-1) uExtraF2B24X101110 := ⟨by decide +kernel⟩
private def uExtraF2B24X101111 := uExtraF2B24X10111.child true
private theorem pExtraF2B24X101111 : Done test (-1) uExtraF2B24X101111 := ⟨by decide +kernel⟩
private theorem pExtraF2B24X10111 : Done test (-1) uExtraF2B24X10111 :=
  Done.join (x := uExtraF2B24X10111) (by decide +kernel) pExtraF2B24X101110 pExtraF2B24X101111
private theorem pExtraF2B24X1011 : Done test (-1) uExtraF2B24X1011 :=
  Done.join (x := uExtraF2B24X1011) (by decide +kernel) pExtraF2B24X10110 pExtraF2B24X10111
private theorem pExtraF2B24X101 : Done test (-1) uExtraF2B24X101 :=
  Done.join (x := uExtraF2B24X101) (by decide +kernel) pExtraF2B24X1010 pExtraF2B24X1011
private theorem pExtraF2B24X10 : Done test (-1) uExtraF2B24X10 :=
  Done.join (x := uExtraF2B24X10) (by decide +kernel) pExtraF2B24X100 pExtraF2B24X101
private def uExtraF2B24X11 := uExtraF2B24X1.child true
private def uExtraF2B24X110 := uExtraF2B24X11.child false
private def uExtraF2B24X1100 := uExtraF2B24X110.child false
private theorem pExtraF2B24X1100 : Done test (-1) uExtraF2B24X1100 := ⟨by decide +kernel⟩
private def uExtraF2B24X1101 := uExtraF2B24X110.child true
private def uExtraF2B24X11010 := uExtraF2B24X1101.child false
private theorem pExtraF2B24X11010 : Done test (-1) uExtraF2B24X11010 := ⟨by decide +kernel⟩
private def uExtraF2B24X11011 := uExtraF2B24X1101.child true
private theorem pExtraF2B24X11011 : Done test (-1) uExtraF2B24X11011 := ⟨by decide +kernel⟩
private theorem pExtraF2B24X1101 : Done test (-1) uExtraF2B24X1101 :=
  Done.join (x := uExtraF2B24X1101) (by decide +kernel) pExtraF2B24X11010 pExtraF2B24X11011
private theorem pExtraF2B24X110 : Done test (-1) uExtraF2B24X110 :=
  Done.join (x := uExtraF2B24X110) (by decide +kernel) pExtraF2B24X1100 pExtraF2B24X1101
private def uExtraF2B24X111 := uExtraF2B24X11.child true
private def uExtraF2B24X1110 := uExtraF2B24X111.child false
private theorem pExtraF2B24X1110 : Done test (-1) uExtraF2B24X1110 := ⟨by decide +kernel⟩
private def uExtraF2B24X1111 := uExtraF2B24X111.child true
private def uExtraF2B24X11110 := uExtraF2B24X1111.child false
private theorem pExtraF2B24X11110 : Done test (-1) uExtraF2B24X11110 := ⟨by decide +kernel⟩
private def uExtraF2B24X11111 := uExtraF2B24X1111.child true
private theorem pExtraF2B24X11111 : Done test (-1) uExtraF2B24X11111 := ⟨by decide +kernel⟩
private theorem pExtraF2B24X1111 : Done test (-1) uExtraF2B24X1111 :=
  Done.join (x := uExtraF2B24X1111) (by decide +kernel) pExtraF2B24X11110 pExtraF2B24X11111
private theorem pExtraF2B24X111 : Done test (-1) uExtraF2B24X111 :=
  Done.join (x := uExtraF2B24X111) (by decide +kernel) pExtraF2B24X1110 pExtraF2B24X1111
private theorem pExtraF2B24X11 : Done test (-1) uExtraF2B24X11 :=
  Done.join (x := uExtraF2B24X11) (by decide +kernel) pExtraF2B24X110 pExtraF2B24X111
private theorem pExtraF2B24X1 : Done test (-1) uExtraF2B24X1 :=
  Done.join (x := uExtraF2B24X1) (by decide +kernel) pExtraF2B24X10 pExtraF2B24X11
private theorem pExtraF2B24X : Done test (-1) uExtraF2B24X :=
  Done.join (x := uExtraF2B24X) (by decide +kernel) pExtraF2B24X0 pExtraF2B24X1

theorem ExtraF2B24 : Done test (-1) ((Job.root corner2).follow [false, false, true, true, true, true, false, true, true, false, false]) := pExtraF2B24X
#print axioms FivePairs.ExtraFaces.ExtraF2B24

end FivePairs.ExtraFaces
