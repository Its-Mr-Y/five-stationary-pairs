module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF6B4X := ((Job.root corner6).follow [false, true, false])
private def uExtraF6B4X0 := uExtraF6B4X.child false
private theorem pExtraF6B4X0 : Done test 1 uExtraF6B4X0 := ⟨by decide +kernel⟩
private def uExtraF6B4X1 := uExtraF6B4X.child true
private def uExtraF6B4X10 := uExtraF6B4X1.child false
private def uExtraF6B4X100 := uExtraF6B4X10.child false
private def uExtraF6B4X1000 := uExtraF6B4X100.child false
private def uExtraF6B4X10000 := uExtraF6B4X1000.child false
private theorem pExtraF6B4X10000 : Done test 1 uExtraF6B4X10000 := ⟨by decide +kernel⟩
private def uExtraF6B4X10001 := uExtraF6B4X1000.child true
private def uExtraF6B4X100010 := uExtraF6B4X10001.child false
private theorem pExtraF6B4X100010 : Done test 1 uExtraF6B4X100010 := ⟨by decide +kernel⟩
private def uExtraF6B4X100011 := uExtraF6B4X10001.child true
private theorem pExtraF6B4X100011 : Done test 1 uExtraF6B4X100011 := ⟨by decide +kernel⟩
private theorem pExtraF6B4X10001 : Done test 1 uExtraF6B4X10001 :=
  Done.join (x := uExtraF6B4X10001) (by decide +kernel) pExtraF6B4X100010 pExtraF6B4X100011
private theorem pExtraF6B4X1000 : Done test 1 uExtraF6B4X1000 :=
  Done.join (x := uExtraF6B4X1000) (by decide +kernel) pExtraF6B4X10000 pExtraF6B4X10001
private def uExtraF6B4X1001 := uExtraF6B4X100.child true
private def uExtraF6B4X10010 := uExtraF6B4X1001.child false
private theorem pExtraF6B4X10010 : Done test 1 uExtraF6B4X10010 := ⟨by decide +kernel⟩
private def uExtraF6B4X10011 := uExtraF6B4X1001.child true
private def uExtraF6B4X100110 := uExtraF6B4X10011.child false
private def uExtraF6B4X1001100 := uExtraF6B4X100110.child false
private theorem pExtraF6B4X1001100 : Done test 1 uExtraF6B4X1001100 := ⟨by decide +kernel⟩
private def uExtraF6B4X1001101 := uExtraF6B4X100110.child true
private theorem pExtraF6B4X1001101 : Done test 1 uExtraF6B4X1001101 := ⟨by decide +kernel⟩
private theorem pExtraF6B4X100110 : Done test 1 uExtraF6B4X100110 :=
  Done.join (x := uExtraF6B4X100110) (by decide +kernel) pExtraF6B4X1001100 pExtraF6B4X1001101
private def uExtraF6B4X100111 := uExtraF6B4X10011.child true
private theorem pExtraF6B4X100111 : Done test 1 uExtraF6B4X100111 := ⟨by decide +kernel⟩
private theorem pExtraF6B4X10011 : Done test 1 uExtraF6B4X10011 :=
  Done.join (x := uExtraF6B4X10011) (by decide +kernel) pExtraF6B4X100110 pExtraF6B4X100111
private theorem pExtraF6B4X1001 : Done test 1 uExtraF6B4X1001 :=
  Done.join (x := uExtraF6B4X1001) (by decide +kernel) pExtraF6B4X10010 pExtraF6B4X10011
private theorem pExtraF6B4X100 : Done test 1 uExtraF6B4X100 :=
  Done.join (x := uExtraF6B4X100) (by decide +kernel) pExtraF6B4X1000 pExtraF6B4X1001
private def uExtraF6B4X101 := uExtraF6B4X10.child true
private def uExtraF6B4X1010 := uExtraF6B4X101.child false
private def uExtraF6B4X10100 := uExtraF6B4X1010.child false
private theorem pExtraF6B4X10100 : Done test 1 uExtraF6B4X10100 := ⟨by decide +kernel⟩
private def uExtraF6B4X10101 := uExtraF6B4X1010.child true
private def uExtraF6B4X101010 := uExtraF6B4X10101.child false
private theorem pExtraF6B4X101010 : Done test 1 uExtraF6B4X101010 := ⟨by decide +kernel⟩
private def uExtraF6B4X101011 := uExtraF6B4X10101.child true
private theorem pExtraF6B4X101011 : Done test 1 uExtraF6B4X101011 := ⟨by decide +kernel⟩
private theorem pExtraF6B4X10101 : Done test 1 uExtraF6B4X10101 :=
  Done.join (x := uExtraF6B4X10101) (by decide +kernel) pExtraF6B4X101010 pExtraF6B4X101011
private theorem pExtraF6B4X1010 : Done test 1 uExtraF6B4X1010 :=
  Done.join (x := uExtraF6B4X1010) (by decide +kernel) pExtraF6B4X10100 pExtraF6B4X10101
private def uExtraF6B4X1011 := uExtraF6B4X101.child true
private def uExtraF6B4X10110 := uExtraF6B4X1011.child false
private theorem pExtraF6B4X10110 : Done test 1 uExtraF6B4X10110 := ⟨by decide +kernel⟩
private def uExtraF6B4X10111 := uExtraF6B4X1011.child true
private def uExtraF6B4X101110 := uExtraF6B4X10111.child false
private def uExtraF6B4X1011100 := uExtraF6B4X101110.child false
private def uExtraF6B4X10111000 := uExtraF6B4X1011100.child false
private theorem pExtraF6B4X10111000 : Done test 1 uExtraF6B4X10111000 := ⟨by decide +kernel⟩
private def uExtraF6B4X10111001 := uExtraF6B4X1011100.child true
private theorem pExtraF6B4X10111001 : Done test 1 uExtraF6B4X10111001 := ⟨by decide +kernel⟩
private theorem pExtraF6B4X1011100 : Done test 1 uExtraF6B4X1011100 :=
  Done.join (x := uExtraF6B4X1011100) (by decide +kernel) pExtraF6B4X10111000 pExtraF6B4X10111001
private def uExtraF6B4X1011101 := uExtraF6B4X101110.child true
private def uExtraF6B4X10111010 := uExtraF6B4X1011101.child false
private theorem pExtraF6B4X10111010 : Done test 1 uExtraF6B4X10111010 := ⟨by decide +kernel⟩
private def uExtraF6B4X10111011 := uExtraF6B4X1011101.child true
private theorem pExtraF6B4X10111011 : Done test 1 uExtraF6B4X10111011 := ⟨by decide +kernel⟩
private theorem pExtraF6B4X1011101 : Done test 1 uExtraF6B4X1011101 :=
  Done.join (x := uExtraF6B4X1011101) (by decide +kernel) pExtraF6B4X10111010 pExtraF6B4X10111011
private theorem pExtraF6B4X101110 : Done test 1 uExtraF6B4X101110 :=
  Done.join (x := uExtraF6B4X101110) (by decide +kernel) pExtraF6B4X1011100 pExtraF6B4X1011101
private def uExtraF6B4X101111 := uExtraF6B4X10111.child true
private def uExtraF6B4X1011110 := uExtraF6B4X101111.child false
private theorem pExtraF6B4X1011110 : Done test 1 uExtraF6B4X1011110 := ⟨by decide +kernel⟩
private def uExtraF6B4X1011111 := uExtraF6B4X101111.child true
private theorem pExtraF6B4X1011111 : Done test 1 uExtraF6B4X1011111 := ⟨by decide +kernel⟩
private theorem pExtraF6B4X101111 : Done test 1 uExtraF6B4X101111 :=
  Done.join (x := uExtraF6B4X101111) (by decide +kernel) pExtraF6B4X1011110 pExtraF6B4X1011111
private theorem pExtraF6B4X10111 : Done test 1 uExtraF6B4X10111 :=
  Done.join (x := uExtraF6B4X10111) (by decide +kernel) pExtraF6B4X101110 pExtraF6B4X101111
private theorem pExtraF6B4X1011 : Done test 1 uExtraF6B4X1011 :=
  Done.join (x := uExtraF6B4X1011) (by decide +kernel) pExtraF6B4X10110 pExtraF6B4X10111
private theorem pExtraF6B4X101 : Done test 1 uExtraF6B4X101 :=
  Done.join (x := uExtraF6B4X101) (by decide +kernel) pExtraF6B4X1010 pExtraF6B4X1011
private theorem pExtraF6B4X10 : Done test 1 uExtraF6B4X10 :=
  Done.join (x := uExtraF6B4X10) (by decide +kernel) pExtraF6B4X100 pExtraF6B4X101
private def uExtraF6B4X11 := uExtraF6B4X1.child true
private def uExtraF6B4X110 := uExtraF6B4X11.child false
private def uExtraF6B4X1100 := uExtraF6B4X110.child false
private theorem pExtraF6B4X1100 : Done test 1 uExtraF6B4X1100 := ⟨by decide +kernel⟩
private def uExtraF6B4X1101 := uExtraF6B4X110.child true
private def uExtraF6B4X11010 := uExtraF6B4X1101.child false
private theorem pExtraF6B4X11010 : Done test 1 uExtraF6B4X11010 := ⟨by decide +kernel⟩
private def uExtraF6B4X11011 := uExtraF6B4X1101.child true
private def uExtraF6B4X110110 := uExtraF6B4X11011.child false
private theorem pExtraF6B4X110110 : Done test 1 uExtraF6B4X110110 := ⟨by decide +kernel⟩
private def uExtraF6B4X110111 := uExtraF6B4X11011.child true
private theorem pExtraF6B4X110111 : Done test 1 uExtraF6B4X110111 := ⟨by decide +kernel⟩
private theorem pExtraF6B4X11011 : Done test 1 uExtraF6B4X11011 :=
  Done.join (x := uExtraF6B4X11011) (by decide +kernel) pExtraF6B4X110110 pExtraF6B4X110111
private theorem pExtraF6B4X1101 : Done test 1 uExtraF6B4X1101 :=
  Done.join (x := uExtraF6B4X1101) (by decide +kernel) pExtraF6B4X11010 pExtraF6B4X11011
private theorem pExtraF6B4X110 : Done test 1 uExtraF6B4X110 :=
  Done.join (x := uExtraF6B4X110) (by decide +kernel) pExtraF6B4X1100 pExtraF6B4X1101
private def uExtraF6B4X111 := uExtraF6B4X11.child true
private def uExtraF6B4X1110 := uExtraF6B4X111.child false
private theorem pExtraF6B4X1110 : Done test 1 uExtraF6B4X1110 := ⟨by decide +kernel⟩
private def uExtraF6B4X1111 := uExtraF6B4X111.child true
private def uExtraF6B4X11110 := uExtraF6B4X1111.child false
private theorem pExtraF6B4X11110 : Done test 1 uExtraF6B4X11110 := ⟨by decide +kernel⟩
private def uExtraF6B4X11111 := uExtraF6B4X1111.child true
private def uExtraF6B4X111110 := uExtraF6B4X11111.child false
private theorem pExtraF6B4X111110 : Done test 1 uExtraF6B4X111110 := ⟨by decide +kernel⟩
private def uExtraF6B4X111111 := uExtraF6B4X11111.child true
private theorem pExtraF6B4X111111 : Done test 1 uExtraF6B4X111111 := ⟨by decide +kernel⟩
private theorem pExtraF6B4X11111 : Done test 1 uExtraF6B4X11111 :=
  Done.join (x := uExtraF6B4X11111) (by decide +kernel) pExtraF6B4X111110 pExtraF6B4X111111
private theorem pExtraF6B4X1111 : Done test 1 uExtraF6B4X1111 :=
  Done.join (x := uExtraF6B4X1111) (by decide +kernel) pExtraF6B4X11110 pExtraF6B4X11111
private theorem pExtraF6B4X111 : Done test 1 uExtraF6B4X111 :=
  Done.join (x := uExtraF6B4X111) (by decide +kernel) pExtraF6B4X1110 pExtraF6B4X1111
private theorem pExtraF6B4X11 : Done test 1 uExtraF6B4X11 :=
  Done.join (x := uExtraF6B4X11) (by decide +kernel) pExtraF6B4X110 pExtraF6B4X111
private theorem pExtraF6B4X1 : Done test 1 uExtraF6B4X1 :=
  Done.join (x := uExtraF6B4X1) (by decide +kernel) pExtraF6B4X10 pExtraF6B4X11
private theorem pExtraF6B4X : Done test 1 uExtraF6B4X :=
  Done.join (x := uExtraF6B4X) (by decide +kernel) pExtraF6B4X0 pExtraF6B4X1

theorem ExtraF6B4 : Done test 1 ((Job.root corner6).follow [false, true, false]) := pExtraF6B4X
#print axioms FivePairs.ExtraFaces.ExtraF6B4

end FivePairs.ExtraFaces
