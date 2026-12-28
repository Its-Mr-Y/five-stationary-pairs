module

public import ExtraFaces

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uExtraF2B27X := ((Job.root corner2).follow [false, false, true, true, true, true, true, false])
private def uExtraF2B27X0 := uExtraF2B27X.child false
private def uExtraF2B27X00 := uExtraF2B27X0.child false
private def uExtraF2B27X000 := uExtraF2B27X00.child false
private def uExtraF2B27X0000 := uExtraF2B27X000.child false
private theorem pExtraF2B27X0000 : Done test (-1) uExtraF2B27X0000 := ⟨by decide +kernel⟩
private def uExtraF2B27X0001 := uExtraF2B27X000.child true
private def uExtraF2B27X00010 := uExtraF2B27X0001.child false
private def uExtraF2B27X000100 := uExtraF2B27X00010.child false
private theorem pExtraF2B27X000100 : Done test (-1) uExtraF2B27X000100 := ⟨by decide +kernel⟩
private def uExtraF2B27X000101 := uExtraF2B27X00010.child true
private theorem pExtraF2B27X000101 : Done test (-1) uExtraF2B27X000101 := ⟨by decide +kernel⟩
private theorem pExtraF2B27X00010 : Done test (-1) uExtraF2B27X00010 :=
  Done.join (x := uExtraF2B27X00010) (by decide +kernel) pExtraF2B27X000100 pExtraF2B27X000101
private def uExtraF2B27X00011 := uExtraF2B27X0001.child true
private theorem pExtraF2B27X00011 : Done test (-1) uExtraF2B27X00011 := ⟨by decide +kernel⟩
private theorem pExtraF2B27X0001 : Done test (-1) uExtraF2B27X0001 :=
  Done.join (x := uExtraF2B27X0001) (by decide +kernel) pExtraF2B27X00010 pExtraF2B27X00011
private theorem pExtraF2B27X000 : Done test (-1) uExtraF2B27X000 :=
  Done.join (x := uExtraF2B27X000) (by decide +kernel) pExtraF2B27X0000 pExtraF2B27X0001
private def uExtraF2B27X001 := uExtraF2B27X00.child true
private theorem pExtraF2B27X001 : Done test (-1) uExtraF2B27X001 := ⟨by decide +kernel⟩
private theorem pExtraF2B27X00 : Done test (-1) uExtraF2B27X00 :=
  Done.join (x := uExtraF2B27X00) (by decide +kernel) pExtraF2B27X000 pExtraF2B27X001
private def uExtraF2B27X01 := uExtraF2B27X0.child true
private def uExtraF2B27X010 := uExtraF2B27X01.child false
private def uExtraF2B27X0100 := uExtraF2B27X010.child false
private theorem pExtraF2B27X0100 : Done test (-1) uExtraF2B27X0100 := ⟨by decide +kernel⟩
private def uExtraF2B27X0101 := uExtraF2B27X010.child true
private def uExtraF2B27X01010 := uExtraF2B27X0101.child false
private def uExtraF2B27X010100 := uExtraF2B27X01010.child false
private theorem pExtraF2B27X010100 : Done test (-1) uExtraF2B27X010100 := ⟨by decide +kernel⟩
private def uExtraF2B27X010101 := uExtraF2B27X01010.child true
private theorem pExtraF2B27X010101 : Done test (-1) uExtraF2B27X010101 := ⟨by decide +kernel⟩
private theorem pExtraF2B27X01010 : Done test (-1) uExtraF2B27X01010 :=
  Done.join (x := uExtraF2B27X01010) (by decide +kernel) pExtraF2B27X010100 pExtraF2B27X010101
private def uExtraF2B27X01011 := uExtraF2B27X0101.child true
private theorem pExtraF2B27X01011 : Done test (-1) uExtraF2B27X01011 := ⟨by decide +kernel⟩
private theorem pExtraF2B27X0101 : Done test (-1) uExtraF2B27X0101 :=
  Done.join (x := uExtraF2B27X0101) (by decide +kernel) pExtraF2B27X01010 pExtraF2B27X01011
private theorem pExtraF2B27X010 : Done test (-1) uExtraF2B27X010 :=
  Done.join (x := uExtraF2B27X010) (by decide +kernel) pExtraF2B27X0100 pExtraF2B27X0101
private def uExtraF2B27X011 := uExtraF2B27X01.child true
private def uExtraF2B27X0110 := uExtraF2B27X011.child false
private theorem pExtraF2B27X0110 : Done test (-1) uExtraF2B27X0110 := ⟨by decide +kernel⟩
private def uExtraF2B27X0111 := uExtraF2B27X011.child true
private def uExtraF2B27X01110 := uExtraF2B27X0111.child false
private theorem pExtraF2B27X01110 : Done test (-1) uExtraF2B27X01110 := ⟨by decide +kernel⟩
private def uExtraF2B27X01111 := uExtraF2B27X0111.child true
private theorem pExtraF2B27X01111 : Done test (-1) uExtraF2B27X01111 := ⟨by decide +kernel⟩
private theorem pExtraF2B27X0111 : Done test (-1) uExtraF2B27X0111 :=
  Done.join (x := uExtraF2B27X0111) (by decide +kernel) pExtraF2B27X01110 pExtraF2B27X01111
private theorem pExtraF2B27X011 : Done test (-1) uExtraF2B27X011 :=
  Done.join (x := uExtraF2B27X011) (by decide +kernel) pExtraF2B27X0110 pExtraF2B27X0111
private theorem pExtraF2B27X01 : Done test (-1) uExtraF2B27X01 :=
  Done.join (x := uExtraF2B27X01) (by decide +kernel) pExtraF2B27X010 pExtraF2B27X011
private theorem pExtraF2B27X0 : Done test (-1) uExtraF2B27X0 :=
  Done.join (x := uExtraF2B27X0) (by decide +kernel) pExtraF2B27X00 pExtraF2B27X01
private def uExtraF2B27X1 := uExtraF2B27X.child true
private def uExtraF2B27X10 := uExtraF2B27X1.child false
private def uExtraF2B27X100 := uExtraF2B27X10.child false
private theorem pExtraF2B27X100 : Done test (-1) uExtraF2B27X100 := ⟨by decide +kernel⟩
private def uExtraF2B27X101 := uExtraF2B27X10.child true
private theorem pExtraF2B27X101 : Done test (-1) uExtraF2B27X101 := ⟨by decide +kernel⟩
private theorem pExtraF2B27X10 : Done test (-1) uExtraF2B27X10 :=
  Done.join (x := uExtraF2B27X10) (by decide +kernel) pExtraF2B27X100 pExtraF2B27X101
private def uExtraF2B27X11 := uExtraF2B27X1.child true
private def uExtraF2B27X110 := uExtraF2B27X11.child false
private theorem pExtraF2B27X110 : Done test (-1) uExtraF2B27X110 := ⟨by decide +kernel⟩
private def uExtraF2B27X111 := uExtraF2B27X11.child true
private def uExtraF2B27X1110 := uExtraF2B27X111.child false
private theorem pExtraF2B27X1110 : Done test (-1) uExtraF2B27X1110 := ⟨by decide +kernel⟩
private def uExtraF2B27X1111 := uExtraF2B27X111.child true
private def uExtraF2B27X11110 := uExtraF2B27X1111.child false
private theorem pExtraF2B27X11110 : Done test (-1) uExtraF2B27X11110 := ⟨by decide +kernel⟩
private def uExtraF2B27X11111 := uExtraF2B27X1111.child true
private theorem pExtraF2B27X11111 : Done test (-1) uExtraF2B27X11111 := ⟨by decide +kernel⟩
private theorem pExtraF2B27X1111 : Done test (-1) uExtraF2B27X1111 :=
  Done.join (x := uExtraF2B27X1111) (by decide +kernel) pExtraF2B27X11110 pExtraF2B27X11111
private theorem pExtraF2B27X111 : Done test (-1) uExtraF2B27X111 :=
  Done.join (x := uExtraF2B27X111) (by decide +kernel) pExtraF2B27X1110 pExtraF2B27X1111
private theorem pExtraF2B27X11 : Done test (-1) uExtraF2B27X11 :=
  Done.join (x := uExtraF2B27X11) (by decide +kernel) pExtraF2B27X110 pExtraF2B27X111
private theorem pExtraF2B27X1 : Done test (-1) uExtraF2B27X1 :=
  Done.join (x := uExtraF2B27X1) (by decide +kernel) pExtraF2B27X10 pExtraF2B27X11
private theorem pExtraF2B27X : Done test (-1) uExtraF2B27X :=
  Done.join (x := uExtraF2B27X) (by decide +kernel) pExtraF2B27X0 pExtraF2B27X1

theorem ExtraF2B27 : Done test (-1) ((Job.root corner2).follow [false, false, true, true, true, true, true, false]) := pExtraF2B27X
#print axioms FivePairs.ExtraFaces.ExtraF2B27

end FivePairs.ExtraFaces
