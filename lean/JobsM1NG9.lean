module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM1NB160 := (((Job.root (roots true) 1 false ordinary1).child true).child false).child false
private def xpM1Nz16X1000 := xcheckJobM1NB160.child false
private def xpM1Nz16X10000 := xpM1Nz16X1000.child false
private def xpM1Nz16X100000 := xpM1Nz16X10000.child false
private def xpM1Nz16X1000000 := xpM1Nz16X100000.child false
private theorem pM1Nz16X1000000 : Done 16 1 xpM1Nz16X1000000 := ⟨by decide +kernel⟩
private def xpM1Nz16X1000001 := xpM1Nz16X100000.child true
private theorem pM1Nz16X1000001 : Done 16 1 xpM1Nz16X1000001 := ⟨by decide +kernel⟩
private theorem pM1Nz16X100000 : Done 16 1 xpM1Nz16X100000 :=
  Done.join (x := xpM1Nz16X100000) (by decide +kernel) pM1Nz16X1000000 pM1Nz16X1000001
private def xpM1Nz16X100001 := xpM1Nz16X10000.child true
private theorem pM1Nz16X100001 : Done 16 1 xpM1Nz16X100001 := ⟨by decide +kernel⟩
private theorem pM1Nz16X10000 : Done 16 1 xpM1Nz16X10000 :=
  Done.join (x := xpM1Nz16X10000) (by decide +kernel) pM1Nz16X100000 pM1Nz16X100001
private def xpM1Nz16X10001 := xpM1Nz16X1000.child true
private theorem pM1Nz16X10001 : Done 16 1 xpM1Nz16X10001 := ⟨by decide +kernel⟩
private theorem pM1Nz16X1000 : Done 16 1 xpM1Nz16X1000 :=
  Done.join (x := xpM1Nz16X1000) (by decide +kernel) pM1Nz16X10000 pM1Nz16X10001
private def xpM1Nz16X1001 := xcheckJobM1NB160.child true
private theorem pM1Nz16X1001 : Done 16 1 xpM1Nz16X1001 := ⟨by decide +kernel⟩
private theorem pM1Nz16X100 : Done 16 1 xcheckJobM1NB160 :=
  Done.join (x := xcheckJobM1NB160) (by decide +kernel) pM1Nz16X1000 pM1Nz16X1001
private def xcheckJobM1NB161 := (((Job.root (roots true) 1 false ordinary1).child true).child false).child true
private def xpM1Nz16X1010 := xcheckJobM1NB161.child false
private def xpM1Nz16X10100 := xpM1Nz16X1010.child false
private def xpM1Nz16X101000 := xpM1Nz16X10100.child false
private def xpM1Nz16X1010000 := xpM1Nz16X101000.child false
private theorem pM1Nz16X1010000 : Done 16 1 xpM1Nz16X1010000 := ⟨by decide +kernel⟩
private def xpM1Nz16X1010001 := xpM1Nz16X101000.child true
private theorem pM1Nz16X1010001 : Done 16 1 xpM1Nz16X1010001 := ⟨by decide +kernel⟩
private theorem pM1Nz16X101000 : Done 16 1 xpM1Nz16X101000 :=
  Done.join (x := xpM1Nz16X101000) (by decide +kernel) pM1Nz16X1010000 pM1Nz16X1010001
private def xpM1Nz16X101001 := xpM1Nz16X10100.child true
private def xpM1Nz16X1010010 := xpM1Nz16X101001.child false
private theorem pM1Nz16X1010010 : Done 16 1 xpM1Nz16X1010010 := ⟨by decide +kernel⟩
private def xpM1Nz16X1010011 := xpM1Nz16X101001.child true
private def xpM1Nz16X10100110 := xpM1Nz16X1010011.child false
private def xpM1Nz16X101001100 := xpM1Nz16X10100110.child false
private def xpM1Nz16X1010011000 := xpM1Nz16X101001100.child false
private theorem pM1Nz16X1010011000 : Done 16 1 xpM1Nz16X1010011000 := ⟨by decide +kernel⟩
private def xpM1Nz16X1010011001 := xpM1Nz16X101001100.child true
private theorem pM1Nz16X1010011001 : Done 16 1 xpM1Nz16X1010011001 := ⟨by decide +kernel⟩
private theorem pM1Nz16X101001100 : Done 16 1 xpM1Nz16X101001100 :=
  Done.join (x := xpM1Nz16X101001100) (by decide +kernel) pM1Nz16X1010011000 pM1Nz16X1010011001
private def xpM1Nz16X101001101 := xpM1Nz16X10100110.child true
private theorem pM1Nz16X101001101 : Done 16 1 xpM1Nz16X101001101 := ⟨by decide +kernel⟩
private theorem pM1Nz16X10100110 : Done 16 1 xpM1Nz16X10100110 :=
  Done.join (x := xpM1Nz16X10100110) (by decide +kernel) pM1Nz16X101001100 pM1Nz16X101001101
private def xpM1Nz16X10100111 := xpM1Nz16X1010011.child true
private theorem pM1Nz16X10100111 : Done 16 1 xpM1Nz16X10100111 := ⟨by decide +kernel⟩
private theorem pM1Nz16X1010011 : Done 16 1 xpM1Nz16X1010011 :=
  Done.join (x := xpM1Nz16X1010011) (by decide +kernel) pM1Nz16X10100110 pM1Nz16X10100111
private theorem pM1Nz16X101001 : Done 16 1 xpM1Nz16X101001 :=
  Done.join (x := xpM1Nz16X101001) (by decide +kernel) pM1Nz16X1010010 pM1Nz16X1010011
private theorem pM1Nz16X10100 : Done 16 1 xpM1Nz16X10100 :=
  Done.join (x := xpM1Nz16X10100) (by decide +kernel) pM1Nz16X101000 pM1Nz16X101001
private def xpM1Nz16X10101 := xpM1Nz16X1010.child true
private theorem pM1Nz16X10101 : Done 16 1 xpM1Nz16X10101 := ⟨by decide +kernel⟩
private theorem pM1Nz16X1010 : Done 16 1 xpM1Nz16X1010 :=
  Done.join (x := xpM1Nz16X1010) (by decide +kernel) pM1Nz16X10100 pM1Nz16X10101
private def xpM1Nz16X1011 := xcheckJobM1NB161.child true
private theorem pM1Nz16X1011 : Done 16 1 xpM1Nz16X1011 := ⟨by decide +kernel⟩
private theorem pM1Nz16X101 : Done 16 1 xcheckJobM1NB161 :=
  Done.join (x := xcheckJobM1NB161) (by decide +kernel) pM1Nz16X1010 pM1Nz16X1011
theorem checkJobM1NB16 : Done 16 1 (((Job.root (roots true) 1 false ordinary1).child true).child false) :=
  Done.join (x := (((Job.root (roots true) 1 false ordinary1).child true).child false)) (by decide +kernel) pM1Nz16X100 pM1Nz16X101

#print axioms FivePairs.ChartData.checkJobM1NB16

private def xcheckJobM1NB170 := ((((Job.root (roots true) 1 false ordinary1).child true).child true).child false).child false
private def xpM1Nz17X11000 := xcheckJobM1NB170.child false
private def xpM1Nz17X110000 := xpM1Nz17X11000.child false
private def xpM1Nz17X1100000 := xpM1Nz17X110000.child false
private theorem pM1Nz17X1100000 : Done 16 1 xpM1Nz17X1100000 := ⟨by decide +kernel⟩
private def xpM1Nz17X1100001 := xpM1Nz17X110000.child true
private def xpM1Nz17X11000010 := xpM1Nz17X1100001.child false
private theorem pM1Nz17X11000010 : Done 16 1 xpM1Nz17X11000010 := ⟨by decide +kernel⟩
private def xpM1Nz17X11000011 := xpM1Nz17X1100001.child true
private def xpM1Nz17X110000110 := xpM1Nz17X11000011.child false
private theorem pM1Nz17X110000110 : Done 16 1 xpM1Nz17X110000110 := ⟨by decide +kernel⟩
private def xpM1Nz17X110000111 := xpM1Nz17X11000011.child true
private theorem pM1Nz17X110000111 : Done 16 1 xpM1Nz17X110000111 := ⟨by decide +kernel⟩
private theorem pM1Nz17X11000011 : Done 16 1 xpM1Nz17X11000011 :=
  Done.join (x := xpM1Nz17X11000011) (by decide +kernel) pM1Nz17X110000110 pM1Nz17X110000111
private theorem pM1Nz17X1100001 : Done 16 1 xpM1Nz17X1100001 :=
  Done.join (x := xpM1Nz17X1100001) (by decide +kernel) pM1Nz17X11000010 pM1Nz17X11000011
private theorem pM1Nz17X110000 : Done 16 1 xpM1Nz17X110000 :=
  Done.join (x := xpM1Nz17X110000) (by decide +kernel) pM1Nz17X1100000 pM1Nz17X1100001
private def xpM1Nz17X110001 := xpM1Nz17X11000.child true
private def xpM1Nz17X1100010 := xpM1Nz17X110001.child false
private theorem pM1Nz17X1100010 : Done 16 1 xpM1Nz17X1100010 := ⟨by decide +kernel⟩
private def xpM1Nz17X1100011 := xpM1Nz17X110001.child true
private def xpM1Nz17X11000110 := xpM1Nz17X1100011.child false
private theorem pM1Nz17X11000110 : Done 16 1 xpM1Nz17X11000110 := ⟨by decide +kernel⟩
private def xpM1Nz17X11000111 := xpM1Nz17X1100011.child true
private def xpM1Nz17X110001110 := xpM1Nz17X11000111.child false
private theorem pM1Nz17X110001110 : Done 16 1 xpM1Nz17X110001110 := ⟨by decide +kernel⟩
private def xpM1Nz17X110001111 := xpM1Nz17X11000111.child true
private theorem pM1Nz17X110001111 : Done 16 1 xpM1Nz17X110001111 := ⟨by decide +kernel⟩
private theorem pM1Nz17X11000111 : Done 16 1 xpM1Nz17X11000111 :=
  Done.join (x := xpM1Nz17X11000111) (by decide +kernel) pM1Nz17X110001110 pM1Nz17X110001111
private theorem pM1Nz17X1100011 : Done 16 1 xpM1Nz17X1100011 :=
  Done.join (x := xpM1Nz17X1100011) (by decide +kernel) pM1Nz17X11000110 pM1Nz17X11000111
private theorem pM1Nz17X110001 : Done 16 1 xpM1Nz17X110001 :=
  Done.join (x := xpM1Nz17X110001) (by decide +kernel) pM1Nz17X1100010 pM1Nz17X1100011
private theorem pM1Nz17X11000 : Done 16 1 xpM1Nz17X11000 :=
  Done.join (x := xpM1Nz17X11000) (by decide +kernel) pM1Nz17X110000 pM1Nz17X110001
private def xpM1Nz17X11001 := xcheckJobM1NB170.child true
private theorem pM1Nz17X11001 : Done 16 1 xpM1Nz17X11001 := ⟨by decide +kernel⟩
private theorem pM1Nz17X1100 : Done 16 1 xcheckJobM1NB170 :=
  Done.join (x := xcheckJobM1NB170) (by decide +kernel) pM1Nz17X11000 pM1Nz17X11001
private def xcheckJobM1NB171 := ((((Job.root (roots true) 1 false ordinary1).child true).child true).child false).child true
private def xpM1Nz17X11010 := xcheckJobM1NB171.child false
private def xpM1Nz17X110100 := xpM1Nz17X11010.child false
private def xpM1Nz17X1101000 := xpM1Nz17X110100.child false
private def xpM1Nz17X11010000 := xpM1Nz17X1101000.child false
private def xpM1Nz17X110100000 := xpM1Nz17X11010000.child false
private theorem pM1Nz17X110100000 : Done 16 1 xpM1Nz17X110100000 := ⟨by decide +kernel⟩
private def xpM1Nz17X110100001 := xpM1Nz17X11010000.child true
private theorem pM1Nz17X110100001 : Done 16 1 xpM1Nz17X110100001 := ⟨by decide +kernel⟩
private theorem pM1Nz17X11010000 : Done 16 1 xpM1Nz17X11010000 :=
  Done.join (x := xpM1Nz17X11010000) (by decide +kernel) pM1Nz17X110100000 pM1Nz17X110100001
private def xpM1Nz17X11010001 := xpM1Nz17X1101000.child true
private theorem pM1Nz17X11010001 : Done 16 1 xpM1Nz17X11010001 := ⟨by decide +kernel⟩
private theorem pM1Nz17X1101000 : Done 16 1 xpM1Nz17X1101000 :=
  Done.join (x := xpM1Nz17X1101000) (by decide +kernel) pM1Nz17X11010000 pM1Nz17X11010001
private def xpM1Nz17X1101001 := xpM1Nz17X110100.child true
private theorem pM1Nz17X1101001 : Done 16 1 xpM1Nz17X1101001 := ⟨by decide +kernel⟩
private theorem pM1Nz17X110100 : Done 16 1 xpM1Nz17X110100 :=
  Done.join (x := xpM1Nz17X110100) (by decide +kernel) pM1Nz17X1101000 pM1Nz17X1101001
private def xpM1Nz17X110101 := xpM1Nz17X11010.child true
private theorem pM1Nz17X110101 : Done 16 1 xpM1Nz17X110101 := ⟨by decide +kernel⟩
private theorem pM1Nz17X11010 : Done 16 1 xpM1Nz17X11010 :=
  Done.join (x := xpM1Nz17X11010) (by decide +kernel) pM1Nz17X110100 pM1Nz17X110101
private def xpM1Nz17X11011 := xcheckJobM1NB171.child true
private theorem pM1Nz17X11011 : Done 16 1 xpM1Nz17X11011 := ⟨by decide +kernel⟩
private theorem pM1Nz17X1101 : Done 16 1 xcheckJobM1NB171 :=
  Done.join (x := xcheckJobM1NB171) (by decide +kernel) pM1Nz17X11010 pM1Nz17X11011
theorem checkJobM1NB17 : Done 16 1 ((((Job.root (roots true) 1 false ordinary1).child true).child true).child false) :=
  Done.join (x := ((((Job.root (roots true) 1 false ordinary1).child true).child true).child false)) (by decide +kernel) pM1Nz17X1100 pM1Nz17X1101

#print axioms FivePairs.ChartData.checkJobM1NB17

theorem checkJobM1NB18 : Done 16 1 (((((Job.root (roots true) 1 false ordinary1).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM1NB18

end FivePairs.ChartData
