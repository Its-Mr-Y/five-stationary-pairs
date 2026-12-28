module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF6B12X := ((Job.root corner6).follow [true, true, false])
private def uExtraF6B12X0 := uExtraF6B12X.child false
private theorem pExtraF6B12X0 : Done test 1 uExtraF6B12X0 := ⟨by decide +kernel⟩
private def uExtraF6B12X1 := uExtraF6B12X.child true
private def uExtraF6B12X10 := uExtraF6B12X1.child false
private def uExtraF6B12X100 := uExtraF6B12X10.child false
private def uExtraF6B12X1000 := uExtraF6B12X100.child false
private theorem pExtraF6B12X1000 : Done test 1 uExtraF6B12X1000 := ⟨by decide +kernel⟩
private def uExtraF6B12X1001 := uExtraF6B12X100.child true
private def uExtraF6B12X10010 := uExtraF6B12X1001.child false
private theorem pExtraF6B12X10010 : Done test 1 uExtraF6B12X10010 := ⟨by decide +kernel⟩
private def uExtraF6B12X10011 := uExtraF6B12X1001.child true
private def uExtraF6B12X100110 := uExtraF6B12X10011.child false
private theorem pExtraF6B12X100110 : Done test 1 uExtraF6B12X100110 := ⟨by decide +kernel⟩
private def uExtraF6B12X100111 := uExtraF6B12X10011.child true
private def uExtraF6B12X1001110 := uExtraF6B12X100111.child false
private theorem pExtraF6B12X1001110 : Done test 1 uExtraF6B12X1001110 := ⟨by decide +kernel⟩
private def uExtraF6B12X1001111 := uExtraF6B12X100111.child true
private theorem pExtraF6B12X1001111 : Done test 1 uExtraF6B12X1001111 := ⟨by decide +kernel⟩
private theorem pExtraF6B12X100111 : Done test 1 uExtraF6B12X100111 :=
  Done.join (x := uExtraF6B12X100111) (by decide +kernel) pExtraF6B12X1001110 pExtraF6B12X1001111
private theorem pExtraF6B12X10011 : Done test 1 uExtraF6B12X10011 :=
  Done.join (x := uExtraF6B12X10011) (by decide +kernel) pExtraF6B12X100110 pExtraF6B12X100111
private theorem pExtraF6B12X1001 : Done test 1 uExtraF6B12X1001 :=
  Done.join (x := uExtraF6B12X1001) (by decide +kernel) pExtraF6B12X10010 pExtraF6B12X10011
private theorem pExtraF6B12X100 : Done test 1 uExtraF6B12X100 :=
  Done.join (x := uExtraF6B12X100) (by decide +kernel) pExtraF6B12X1000 pExtraF6B12X1001
private def uExtraF6B12X101 := uExtraF6B12X10.child true
private def uExtraF6B12X1010 := uExtraF6B12X101.child false
private theorem pExtraF6B12X1010 : Done test 1 uExtraF6B12X1010 := ⟨by decide +kernel⟩
private def uExtraF6B12X1011 := uExtraF6B12X101.child true
private def uExtraF6B12X10110 := uExtraF6B12X1011.child false
private theorem pExtraF6B12X10110 : Done test 1 uExtraF6B12X10110 := ⟨by decide +kernel⟩
private def uExtraF6B12X10111 := uExtraF6B12X1011.child true
private def uExtraF6B12X101110 := uExtraF6B12X10111.child false
private theorem pExtraF6B12X101110 : Done test 1 uExtraF6B12X101110 := ⟨by decide +kernel⟩
private def uExtraF6B12X101111 := uExtraF6B12X10111.child true
private def uExtraF6B12X1011110 := uExtraF6B12X101111.child false
private theorem pExtraF6B12X1011110 : Done test 1 uExtraF6B12X1011110 := ⟨by decide +kernel⟩
private def uExtraF6B12X1011111 := uExtraF6B12X101111.child true
private theorem pExtraF6B12X1011111 : Done test 1 uExtraF6B12X1011111 := ⟨by decide +kernel⟩
private theorem pExtraF6B12X101111 : Done test 1 uExtraF6B12X101111 :=
  Done.join (x := uExtraF6B12X101111) (by decide +kernel) pExtraF6B12X1011110 pExtraF6B12X1011111
private theorem pExtraF6B12X10111 : Done test 1 uExtraF6B12X10111 :=
  Done.join (x := uExtraF6B12X10111) (by decide +kernel) pExtraF6B12X101110 pExtraF6B12X101111
private theorem pExtraF6B12X1011 : Done test 1 uExtraF6B12X1011 :=
  Done.join (x := uExtraF6B12X1011) (by decide +kernel) pExtraF6B12X10110 pExtraF6B12X10111
private theorem pExtraF6B12X101 : Done test 1 uExtraF6B12X101 :=
  Done.join (x := uExtraF6B12X101) (by decide +kernel) pExtraF6B12X1010 pExtraF6B12X1011
private theorem pExtraF6B12X10 : Done test 1 uExtraF6B12X10 :=
  Done.join (x := uExtraF6B12X10) (by decide +kernel) pExtraF6B12X100 pExtraF6B12X101
private def uExtraF6B12X11 := uExtraF6B12X1.child true
private def uExtraF6B12X110 := uExtraF6B12X11.child false
private def uExtraF6B12X1100 := uExtraF6B12X110.child false
private def uExtraF6B12X11000 := uExtraF6B12X1100.child false
private theorem pExtraF6B12X11000 : Done test 1 uExtraF6B12X11000 := ⟨by decide +kernel⟩
private def uExtraF6B12X11001 := uExtraF6B12X1100.child true
private def uExtraF6B12X110010 := uExtraF6B12X11001.child false
private theorem pExtraF6B12X110010 : Done test 1 uExtraF6B12X110010 := ⟨by decide +kernel⟩
private def uExtraF6B12X110011 := uExtraF6B12X11001.child true
private theorem pExtraF6B12X110011 : Done test 1 uExtraF6B12X110011 := ⟨by decide +kernel⟩
private theorem pExtraF6B12X11001 : Done test 1 uExtraF6B12X11001 :=
  Done.join (x := uExtraF6B12X11001) (by decide +kernel) pExtraF6B12X110010 pExtraF6B12X110011
private theorem pExtraF6B12X1100 : Done test 1 uExtraF6B12X1100 :=
  Done.join (x := uExtraF6B12X1100) (by decide +kernel) pExtraF6B12X11000 pExtraF6B12X11001
private def uExtraF6B12X1101 := uExtraF6B12X110.child true
private def uExtraF6B12X11010 := uExtraF6B12X1101.child false
private theorem pExtraF6B12X11010 : Done test 1 uExtraF6B12X11010 := ⟨by decide +kernel⟩
private def uExtraF6B12X11011 := uExtraF6B12X1101.child true
private def uExtraF6B12X110110 := uExtraF6B12X11011.child false
private def uExtraF6B12X1101100 := uExtraF6B12X110110.child false
private theorem pExtraF6B12X1101100 : Done test 1 uExtraF6B12X1101100 := ⟨by decide +kernel⟩
private def uExtraF6B12X1101101 := uExtraF6B12X110110.child true
private theorem pExtraF6B12X1101101 : Done test 1 uExtraF6B12X1101101 := ⟨by decide +kernel⟩
private theorem pExtraF6B12X110110 : Done test 1 uExtraF6B12X110110 :=
  Done.join (x := uExtraF6B12X110110) (by decide +kernel) pExtraF6B12X1101100 pExtraF6B12X1101101
private def uExtraF6B12X110111 := uExtraF6B12X11011.child true
private def uExtraF6B12X1101110 := uExtraF6B12X110111.child false
private theorem pExtraF6B12X1101110 : Done test 1 uExtraF6B12X1101110 := ⟨by decide +kernel⟩
private def uExtraF6B12X1101111 := uExtraF6B12X110111.child true
private theorem pExtraF6B12X1101111 : Done test 1 uExtraF6B12X1101111 := ⟨by decide +kernel⟩
private theorem pExtraF6B12X110111 : Done test 1 uExtraF6B12X110111 :=
  Done.join (x := uExtraF6B12X110111) (by decide +kernel) pExtraF6B12X1101110 pExtraF6B12X1101111
private theorem pExtraF6B12X11011 : Done test 1 uExtraF6B12X11011 :=
  Done.join (x := uExtraF6B12X11011) (by decide +kernel) pExtraF6B12X110110 pExtraF6B12X110111
private theorem pExtraF6B12X1101 : Done test 1 uExtraF6B12X1101 :=
  Done.join (x := uExtraF6B12X1101) (by decide +kernel) pExtraF6B12X11010 pExtraF6B12X11011
private theorem pExtraF6B12X110 : Done test 1 uExtraF6B12X110 :=
  Done.join (x := uExtraF6B12X110) (by decide +kernel) pExtraF6B12X1100 pExtraF6B12X1101
private def uExtraF6B12X111 := uExtraF6B12X11.child true
private def uExtraF6B12X1110 := uExtraF6B12X111.child false
private def uExtraF6B12X11100 := uExtraF6B12X1110.child false
private theorem pExtraF6B12X11100 : Done test 1 uExtraF6B12X11100 := ⟨by decide +kernel⟩
private def uExtraF6B12X11101 := uExtraF6B12X1110.child true
private def uExtraF6B12X111010 := uExtraF6B12X11101.child false
private theorem pExtraF6B12X111010 : Done test 1 uExtraF6B12X111010 := ⟨by decide +kernel⟩
private def uExtraF6B12X111011 := uExtraF6B12X11101.child true
private theorem pExtraF6B12X111011 : Done test 1 uExtraF6B12X111011 := ⟨by decide +kernel⟩
private theorem pExtraF6B12X11101 : Done test 1 uExtraF6B12X11101 :=
  Done.join (x := uExtraF6B12X11101) (by decide +kernel) pExtraF6B12X111010 pExtraF6B12X111011
private theorem pExtraF6B12X1110 : Done test 1 uExtraF6B12X1110 :=
  Done.join (x := uExtraF6B12X1110) (by decide +kernel) pExtraF6B12X11100 pExtraF6B12X11101
private def uExtraF6B12X1111 := uExtraF6B12X111.child true
private def uExtraF6B12X11110 := uExtraF6B12X1111.child false
private theorem pExtraF6B12X11110 : Done test 1 uExtraF6B12X11110 := ⟨by decide +kernel⟩
private def uExtraF6B12X11111 := uExtraF6B12X1111.child true
private def uExtraF6B12X111110 := uExtraF6B12X11111.child false
private def uExtraF6B12X1111100 := uExtraF6B12X111110.child false
private theorem pExtraF6B12X1111100 : Done test 1 uExtraF6B12X1111100 := ⟨by decide +kernel⟩
private def uExtraF6B12X1111101 := uExtraF6B12X111110.child true
private theorem pExtraF6B12X1111101 : Done test 1 uExtraF6B12X1111101 := ⟨by decide +kernel⟩
private theorem pExtraF6B12X111110 : Done test 1 uExtraF6B12X111110 :=
  Done.join (x := uExtraF6B12X111110) (by decide +kernel) pExtraF6B12X1111100 pExtraF6B12X1111101
private def uExtraF6B12X111111 := uExtraF6B12X11111.child true
private def uExtraF6B12X1111110 := uExtraF6B12X111111.child false
private theorem pExtraF6B12X1111110 : Done test 1 uExtraF6B12X1111110 := ⟨by decide +kernel⟩
private def uExtraF6B12X1111111 := uExtraF6B12X111111.child true
private theorem pExtraF6B12X1111111 : Done test 1 uExtraF6B12X1111111 := ⟨by decide +kernel⟩
private theorem pExtraF6B12X111111 : Done test 1 uExtraF6B12X111111 :=
  Done.join (x := uExtraF6B12X111111) (by decide +kernel) pExtraF6B12X1111110 pExtraF6B12X1111111
private theorem pExtraF6B12X11111 : Done test 1 uExtraF6B12X11111 :=
  Done.join (x := uExtraF6B12X11111) (by decide +kernel) pExtraF6B12X111110 pExtraF6B12X111111
private theorem pExtraF6B12X1111 : Done test 1 uExtraF6B12X1111 :=
  Done.join (x := uExtraF6B12X1111) (by decide +kernel) pExtraF6B12X11110 pExtraF6B12X11111
private theorem pExtraF6B12X111 : Done test 1 uExtraF6B12X111 :=
  Done.join (x := uExtraF6B12X111) (by decide +kernel) pExtraF6B12X1110 pExtraF6B12X1111
private theorem pExtraF6B12X11 : Done test 1 uExtraF6B12X11 :=
  Done.join (x := uExtraF6B12X11) (by decide +kernel) pExtraF6B12X110 pExtraF6B12X111
private theorem pExtraF6B12X1 : Done test 1 uExtraF6B12X1 :=
  Done.join (x := uExtraF6B12X1) (by decide +kernel) pExtraF6B12X10 pExtraF6B12X11
private theorem pExtraF6B12X : Done test 1 uExtraF6B12X :=
  Done.join (x := uExtraF6B12X) (by decide +kernel) pExtraF6B12X0 pExtraF6B12X1

theorem ExtraF6B12 : Done test 1 ((Job.root corner6).follow [true, true, false]) := pExtraF6B12X
#print axioms FivePairs.ExtraFaces.ExtraF6B12

end FivePairs.ExtraFaces
