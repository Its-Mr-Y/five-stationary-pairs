module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B73X := ((Job.root corner2).follow [true, false, true, true, true, true, false])
private def uExtraF2B73X0 := uExtraF2B73X.child false
private theorem pExtraF2B73X0 : Done test (-1) uExtraF2B73X0 := ⟨by decide +kernel⟩
private def uExtraF2B73X1 := uExtraF2B73X.child true
private def uExtraF2B73X10 := uExtraF2B73X1.child false
private def uExtraF2B73X100 := uExtraF2B73X10.child false
private def uExtraF2B73X1000 := uExtraF2B73X100.child false
private def uExtraF2B73X10000 := uExtraF2B73X1000.child false
private theorem pExtraF2B73X10000 : Done test (-1) uExtraF2B73X10000 := ⟨by decide +kernel⟩
private def uExtraF2B73X10001 := uExtraF2B73X1000.child true
private def uExtraF2B73X100010 := uExtraF2B73X10001.child false
private theorem pExtraF2B73X100010 : Done test (-1) uExtraF2B73X100010 := ⟨by decide +kernel⟩
private def uExtraF2B73X100011 := uExtraF2B73X10001.child true
private theorem pExtraF2B73X100011 : Done test (-1) uExtraF2B73X100011 := ⟨by decide +kernel⟩
private theorem pExtraF2B73X10001 : Done test (-1) uExtraF2B73X10001 :=
  Done.join (x := uExtraF2B73X10001) (by decide +kernel) pExtraF2B73X100010 pExtraF2B73X100011
private theorem pExtraF2B73X1000 : Done test (-1) uExtraF2B73X1000 :=
  Done.join (x := uExtraF2B73X1000) (by decide +kernel) pExtraF2B73X10000 pExtraF2B73X10001
private def uExtraF2B73X1001 := uExtraF2B73X100.child true
private def uExtraF2B73X10010 := uExtraF2B73X1001.child false
private theorem pExtraF2B73X10010 : Done test (-1) uExtraF2B73X10010 := ⟨by decide +kernel⟩
private def uExtraF2B73X10011 := uExtraF2B73X1001.child true
private def uExtraF2B73X100110 := uExtraF2B73X10011.child false
private def uExtraF2B73X1001100 := uExtraF2B73X100110.child false
private theorem pExtraF2B73X1001100 : Done test (-1) uExtraF2B73X1001100 := ⟨by decide +kernel⟩
private def uExtraF2B73X1001101 := uExtraF2B73X100110.child true
private theorem pExtraF2B73X1001101 : Done test (-1) uExtraF2B73X1001101 := ⟨by decide +kernel⟩
private theorem pExtraF2B73X100110 : Done test (-1) uExtraF2B73X100110 :=
  Done.join (x := uExtraF2B73X100110) (by decide +kernel) pExtraF2B73X1001100 pExtraF2B73X1001101
private def uExtraF2B73X100111 := uExtraF2B73X10011.child true
private theorem pExtraF2B73X100111 : Done test (-1) uExtraF2B73X100111 := ⟨by decide +kernel⟩
private theorem pExtraF2B73X10011 : Done test (-1) uExtraF2B73X10011 :=
  Done.join (x := uExtraF2B73X10011) (by decide +kernel) pExtraF2B73X100110 pExtraF2B73X100111
private theorem pExtraF2B73X1001 : Done test (-1) uExtraF2B73X1001 :=
  Done.join (x := uExtraF2B73X1001) (by decide +kernel) pExtraF2B73X10010 pExtraF2B73X10011
private theorem pExtraF2B73X100 : Done test (-1) uExtraF2B73X100 :=
  Done.join (x := uExtraF2B73X100) (by decide +kernel) pExtraF2B73X1000 pExtraF2B73X1001
private def uExtraF2B73X101 := uExtraF2B73X10.child true
private def uExtraF2B73X1010 := uExtraF2B73X101.child false
private def uExtraF2B73X10100 := uExtraF2B73X1010.child false
private theorem pExtraF2B73X10100 : Done test (-1) uExtraF2B73X10100 := ⟨by decide +kernel⟩
private def uExtraF2B73X10101 := uExtraF2B73X1010.child true
private theorem pExtraF2B73X10101 : Done test (-1) uExtraF2B73X10101 := ⟨by decide +kernel⟩
private theorem pExtraF2B73X1010 : Done test (-1) uExtraF2B73X1010 :=
  Done.join (x := uExtraF2B73X1010) (by decide +kernel) pExtraF2B73X10100 pExtraF2B73X10101
private def uExtraF2B73X1011 := uExtraF2B73X101.child true
private def uExtraF2B73X10110 := uExtraF2B73X1011.child false
private theorem pExtraF2B73X10110 : Done test (-1) uExtraF2B73X10110 := ⟨by decide +kernel⟩
private def uExtraF2B73X10111 := uExtraF2B73X1011.child true
private def uExtraF2B73X101110 := uExtraF2B73X10111.child false
private def uExtraF2B73X1011100 := uExtraF2B73X101110.child false
private theorem pExtraF2B73X1011100 : Done test (-1) uExtraF2B73X1011100 := ⟨by decide +kernel⟩
private def uExtraF2B73X1011101 := uExtraF2B73X101110.child true
private theorem pExtraF2B73X1011101 : Done test (-1) uExtraF2B73X1011101 := ⟨by decide +kernel⟩
private theorem pExtraF2B73X101110 : Done test (-1) uExtraF2B73X101110 :=
  Done.join (x := uExtraF2B73X101110) (by decide +kernel) pExtraF2B73X1011100 pExtraF2B73X1011101
private def uExtraF2B73X101111 := uExtraF2B73X10111.child true
private theorem pExtraF2B73X101111 : Done test (-1) uExtraF2B73X101111 := ⟨by decide +kernel⟩
private theorem pExtraF2B73X10111 : Done test (-1) uExtraF2B73X10111 :=
  Done.join (x := uExtraF2B73X10111) (by decide +kernel) pExtraF2B73X101110 pExtraF2B73X101111
private theorem pExtraF2B73X1011 : Done test (-1) uExtraF2B73X1011 :=
  Done.join (x := uExtraF2B73X1011) (by decide +kernel) pExtraF2B73X10110 pExtraF2B73X10111
private theorem pExtraF2B73X101 : Done test (-1) uExtraF2B73X101 :=
  Done.join (x := uExtraF2B73X101) (by decide +kernel) pExtraF2B73X1010 pExtraF2B73X1011
private theorem pExtraF2B73X10 : Done test (-1) uExtraF2B73X10 :=
  Done.join (x := uExtraF2B73X10) (by decide +kernel) pExtraF2B73X100 pExtraF2B73X101
private def uExtraF2B73X11 := uExtraF2B73X1.child true
private def uExtraF2B73X110 := uExtraF2B73X11.child false
private def uExtraF2B73X1100 := uExtraF2B73X110.child false
private theorem pExtraF2B73X1100 : Done test (-1) uExtraF2B73X1100 := ⟨by decide +kernel⟩
private def uExtraF2B73X1101 := uExtraF2B73X110.child true
private def uExtraF2B73X11010 := uExtraF2B73X1101.child false
private theorem pExtraF2B73X11010 : Done test (-1) uExtraF2B73X11010 := ⟨by decide +kernel⟩
private def uExtraF2B73X11011 := uExtraF2B73X1101.child true
private theorem pExtraF2B73X11011 : Done test (-1) uExtraF2B73X11011 := ⟨by decide +kernel⟩
private theorem pExtraF2B73X1101 : Done test (-1) uExtraF2B73X1101 :=
  Done.join (x := uExtraF2B73X1101) (by decide +kernel) pExtraF2B73X11010 pExtraF2B73X11011
private theorem pExtraF2B73X110 : Done test (-1) uExtraF2B73X110 :=
  Done.join (x := uExtraF2B73X110) (by decide +kernel) pExtraF2B73X1100 pExtraF2B73X1101
private def uExtraF2B73X111 := uExtraF2B73X11.child true
private def uExtraF2B73X1110 := uExtraF2B73X111.child false
private theorem pExtraF2B73X1110 : Done test (-1) uExtraF2B73X1110 := ⟨by decide +kernel⟩
private def uExtraF2B73X1111 := uExtraF2B73X111.child true
private def uExtraF2B73X11110 := uExtraF2B73X1111.child false
private theorem pExtraF2B73X11110 : Done test (-1) uExtraF2B73X11110 := ⟨by decide +kernel⟩
private def uExtraF2B73X11111 := uExtraF2B73X1111.child true
private theorem pExtraF2B73X11111 : Done test (-1) uExtraF2B73X11111 := ⟨by decide +kernel⟩
private theorem pExtraF2B73X1111 : Done test (-1) uExtraF2B73X1111 :=
  Done.join (x := uExtraF2B73X1111) (by decide +kernel) pExtraF2B73X11110 pExtraF2B73X11111
private theorem pExtraF2B73X111 : Done test (-1) uExtraF2B73X111 :=
  Done.join (x := uExtraF2B73X111) (by decide +kernel) pExtraF2B73X1110 pExtraF2B73X1111
private theorem pExtraF2B73X11 : Done test (-1) uExtraF2B73X11 :=
  Done.join (x := uExtraF2B73X11) (by decide +kernel) pExtraF2B73X110 pExtraF2B73X111
private theorem pExtraF2B73X1 : Done test (-1) uExtraF2B73X1 :=
  Done.join (x := uExtraF2B73X1) (by decide +kernel) pExtraF2B73X10 pExtraF2B73X11
private theorem pExtraF2B73X : Done test (-1) uExtraF2B73X :=
  Done.join (x := uExtraF2B73X) (by decide +kernel) pExtraF2B73X0 pExtraF2B73X1

theorem ExtraF2B73 : Done test (-1) ((Job.root corner2).follow [true, false, true, true, true, true, false]) := pExtraF2B73X
#print axioms FivePairs.ExtraFaces.ExtraF2B73

end FivePairs.ExtraFaces
