module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF6B0X := ((Job.root corner6).follow [false, false, false])
private def uExtraF6B0X0 := uExtraF6B0X.child false
private theorem pExtraF6B0X0 : Done test 1 uExtraF6B0X0 := ⟨by decide +kernel⟩
private def uExtraF6B0X1 := uExtraF6B0X.child true
private def uExtraF6B0X10 := uExtraF6B0X1.child false
private def uExtraF6B0X100 := uExtraF6B0X10.child false
private def uExtraF6B0X1000 := uExtraF6B0X100.child false
private theorem pExtraF6B0X1000 : Done test 1 uExtraF6B0X1000 := ⟨by decide +kernel⟩
private def uExtraF6B0X1001 := uExtraF6B0X100.child true
private def uExtraF6B0X10010 := uExtraF6B0X1001.child false
private theorem pExtraF6B0X10010 : Done test 1 uExtraF6B0X10010 := ⟨by decide +kernel⟩
private def uExtraF6B0X10011 := uExtraF6B0X1001.child true
private def uExtraF6B0X100110 := uExtraF6B0X10011.child false
private theorem pExtraF6B0X100110 : Done test 1 uExtraF6B0X100110 := ⟨by decide +kernel⟩
private def uExtraF6B0X100111 := uExtraF6B0X10011.child true
private theorem pExtraF6B0X100111 : Done test 1 uExtraF6B0X100111 := ⟨by decide +kernel⟩
private theorem pExtraF6B0X10011 : Done test 1 uExtraF6B0X10011 :=
  Done.join (x := uExtraF6B0X10011) (by decide +kernel) pExtraF6B0X100110 pExtraF6B0X100111
private theorem pExtraF6B0X1001 : Done test 1 uExtraF6B0X1001 :=
  Done.join (x := uExtraF6B0X1001) (by decide +kernel) pExtraF6B0X10010 pExtraF6B0X10011
private theorem pExtraF6B0X100 : Done test 1 uExtraF6B0X100 :=
  Done.join (x := uExtraF6B0X100) (by decide +kernel) pExtraF6B0X1000 pExtraF6B0X1001
private def uExtraF6B0X101 := uExtraF6B0X10.child true
private def uExtraF6B0X1010 := uExtraF6B0X101.child false
private theorem pExtraF6B0X1010 : Done test 1 uExtraF6B0X1010 := ⟨by decide +kernel⟩
private def uExtraF6B0X1011 := uExtraF6B0X101.child true
private def uExtraF6B0X10110 := uExtraF6B0X1011.child false
private theorem pExtraF6B0X10110 : Done test 1 uExtraF6B0X10110 := ⟨by decide +kernel⟩
private def uExtraF6B0X10111 := uExtraF6B0X1011.child true
private def uExtraF6B0X101110 := uExtraF6B0X10111.child false
private def uExtraF6B0X1011100 := uExtraF6B0X101110.child false
private theorem pExtraF6B0X1011100 : Done test 1 uExtraF6B0X1011100 := ⟨by decide +kernel⟩
private def uExtraF6B0X1011101 := uExtraF6B0X101110.child true
private theorem pExtraF6B0X1011101 : Done test 1 uExtraF6B0X1011101 := ⟨by decide +kernel⟩
private theorem pExtraF6B0X101110 : Done test 1 uExtraF6B0X101110 :=
  Done.join (x := uExtraF6B0X101110) (by decide +kernel) pExtraF6B0X1011100 pExtraF6B0X1011101
private def uExtraF6B0X101111 := uExtraF6B0X10111.child true
private theorem pExtraF6B0X101111 : Done test 1 uExtraF6B0X101111 := ⟨by decide +kernel⟩
private theorem pExtraF6B0X10111 : Done test 1 uExtraF6B0X10111 :=
  Done.join (x := uExtraF6B0X10111) (by decide +kernel) pExtraF6B0X101110 pExtraF6B0X101111
private theorem pExtraF6B0X1011 : Done test 1 uExtraF6B0X1011 :=
  Done.join (x := uExtraF6B0X1011) (by decide +kernel) pExtraF6B0X10110 pExtraF6B0X10111
private theorem pExtraF6B0X101 : Done test 1 uExtraF6B0X101 :=
  Done.join (x := uExtraF6B0X101) (by decide +kernel) pExtraF6B0X1010 pExtraF6B0X1011
private theorem pExtraF6B0X10 : Done test 1 uExtraF6B0X10 :=
  Done.join (x := uExtraF6B0X10) (by decide +kernel) pExtraF6B0X100 pExtraF6B0X101
private def uExtraF6B0X11 := uExtraF6B0X1.child true
private def uExtraF6B0X110 := uExtraF6B0X11.child false
private def uExtraF6B0X1100 := uExtraF6B0X110.child false
private theorem pExtraF6B0X1100 : Done test 1 uExtraF6B0X1100 := ⟨by decide +kernel⟩
private def uExtraF6B0X1101 := uExtraF6B0X110.child true
private def uExtraF6B0X11010 := uExtraF6B0X1101.child false
private theorem pExtraF6B0X11010 : Done test 1 uExtraF6B0X11010 := ⟨by decide +kernel⟩
private def uExtraF6B0X11011 := uExtraF6B0X1101.child true
private def uExtraF6B0X110110 := uExtraF6B0X11011.child false
private theorem pExtraF6B0X110110 : Done test 1 uExtraF6B0X110110 := ⟨by decide +kernel⟩
private def uExtraF6B0X110111 := uExtraF6B0X11011.child true
private def uExtraF6B0X1101110 := uExtraF6B0X110111.child false
private theorem pExtraF6B0X1101110 : Done test 1 uExtraF6B0X1101110 := ⟨by decide +kernel⟩
private def uExtraF6B0X1101111 := uExtraF6B0X110111.child true
private theorem pExtraF6B0X1101111 : Done test 1 uExtraF6B0X1101111 := ⟨by decide +kernel⟩
private theorem pExtraF6B0X110111 : Done test 1 uExtraF6B0X110111 :=
  Done.join (x := uExtraF6B0X110111) (by decide +kernel) pExtraF6B0X1101110 pExtraF6B0X1101111
private theorem pExtraF6B0X11011 : Done test 1 uExtraF6B0X11011 :=
  Done.join (x := uExtraF6B0X11011) (by decide +kernel) pExtraF6B0X110110 pExtraF6B0X110111
private theorem pExtraF6B0X1101 : Done test 1 uExtraF6B0X1101 :=
  Done.join (x := uExtraF6B0X1101) (by decide +kernel) pExtraF6B0X11010 pExtraF6B0X11011
private theorem pExtraF6B0X110 : Done test 1 uExtraF6B0X110 :=
  Done.join (x := uExtraF6B0X110) (by decide +kernel) pExtraF6B0X1100 pExtraF6B0X1101
private def uExtraF6B0X111 := uExtraF6B0X11.child true
private def uExtraF6B0X1110 := uExtraF6B0X111.child false
private theorem pExtraF6B0X1110 : Done test 1 uExtraF6B0X1110 := ⟨by decide +kernel⟩
private def uExtraF6B0X1111 := uExtraF6B0X111.child true
private def uExtraF6B0X11110 := uExtraF6B0X1111.child false
private theorem pExtraF6B0X11110 : Done test 1 uExtraF6B0X11110 := ⟨by decide +kernel⟩
private def uExtraF6B0X11111 := uExtraF6B0X1111.child true
private def uExtraF6B0X111110 := uExtraF6B0X11111.child false
private theorem pExtraF6B0X111110 : Done test 1 uExtraF6B0X111110 := ⟨by decide +kernel⟩
private def uExtraF6B0X111111 := uExtraF6B0X11111.child true
private theorem pExtraF6B0X111111 : Done test 1 uExtraF6B0X111111 := ⟨by decide +kernel⟩
private theorem pExtraF6B0X11111 : Done test 1 uExtraF6B0X11111 :=
  Done.join (x := uExtraF6B0X11111) (by decide +kernel) pExtraF6B0X111110 pExtraF6B0X111111
private theorem pExtraF6B0X1111 : Done test 1 uExtraF6B0X1111 :=
  Done.join (x := uExtraF6B0X1111) (by decide +kernel) pExtraF6B0X11110 pExtraF6B0X11111
private theorem pExtraF6B0X111 : Done test 1 uExtraF6B0X111 :=
  Done.join (x := uExtraF6B0X111) (by decide +kernel) pExtraF6B0X1110 pExtraF6B0X1111
private theorem pExtraF6B0X11 : Done test 1 uExtraF6B0X11 :=
  Done.join (x := uExtraF6B0X11) (by decide +kernel) pExtraF6B0X110 pExtraF6B0X111
private theorem pExtraF6B0X1 : Done test 1 uExtraF6B0X1 :=
  Done.join (x := uExtraF6B0X1) (by decide +kernel) pExtraF6B0X10 pExtraF6B0X11
private theorem pExtraF6B0X : Done test 1 uExtraF6B0X :=
  Done.join (x := uExtraF6B0X) (by decide +kernel) pExtraF6B0X0 pExtraF6B0X1

theorem ExtraF6B0 : Done test 1 ((Job.root corner6).follow [false, false, false]) := pExtraF6B0X
#print axioms FivePairs.ExtraFaces.ExtraF6B0

end FivePairs.ExtraFaces
