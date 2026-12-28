module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP6NB120 := (((((((((((Job.root (roots false) 6 false ordinary0).child false).child true).child true).child false).child false).child false).child false).child false).child false).child false).child false
private def xpP6Nz12X011000000000 := xcheckJobP6NB120.child false
private theorem pP6Nz12X011000000000 : Done 16 6 xpP6Nz12X011000000000 := ⟨by decide +kernel⟩
private def xpP6Nz12X011000000001 := xcheckJobP6NB120.child true
private def xpP6Nz12X0110000000010 := xpP6Nz12X011000000001.child false
private def xpP6Nz12X01100000000100 := xpP6Nz12X0110000000010.child false
private def xpP6Nz12X011000000001000 := xpP6Nz12X01100000000100.child false
private def xpP6Nz12X0110000000010000 := xpP6Nz12X011000000001000.child false
private theorem pP6Nz12X0110000000010000 : Done 16 6 xpP6Nz12X0110000000010000 := ⟨by decide +kernel⟩
private def xpP6Nz12X0110000000010001 := xpP6Nz12X011000000001000.child true
private def xpP6Nz12X01100000000100010 := xpP6Nz12X0110000000010001.child false
private theorem pP6Nz12X01100000000100010 : Done 16 6 xpP6Nz12X01100000000100010 := ⟨by decide +kernel⟩
private def xpP6Nz12X01100000000100011 := xpP6Nz12X0110000000010001.child true
private def xpP6Nz12X011000000001000110 := xpP6Nz12X01100000000100011.child false
private def xpP6Nz12X0110000000010001100 := xpP6Nz12X011000000001000110.child false
private theorem pP6Nz12X0110000000010001100 : Done 16 6 xpP6Nz12X0110000000010001100 := ⟨by decide +kernel⟩
private def xpP6Nz12X0110000000010001101 := xpP6Nz12X011000000001000110.child true
private theorem pP6Nz12X0110000000010001101 : Done 16 6 xpP6Nz12X0110000000010001101 := ⟨by decide +kernel⟩
private theorem pP6Nz12X011000000001000110 : Done 16 6 xpP6Nz12X011000000001000110 :=
  Done.join (x := xpP6Nz12X011000000001000110) (by decide +kernel) pP6Nz12X0110000000010001100 pP6Nz12X0110000000010001101
private def xpP6Nz12X011000000001000111 := xpP6Nz12X01100000000100011.child true
private theorem pP6Nz12X011000000001000111 : Done 16 6 xpP6Nz12X011000000001000111 := ⟨by decide +kernel⟩
private theorem pP6Nz12X01100000000100011 : Done 16 6 xpP6Nz12X01100000000100011 :=
  Done.join (x := xpP6Nz12X01100000000100011) (by decide +kernel) pP6Nz12X011000000001000110 pP6Nz12X011000000001000111
private theorem pP6Nz12X0110000000010001 : Done 16 6 xpP6Nz12X0110000000010001 :=
  Done.join (x := xpP6Nz12X0110000000010001) (by decide +kernel) pP6Nz12X01100000000100010 pP6Nz12X01100000000100011
private theorem pP6Nz12X011000000001000 : Done 16 6 xpP6Nz12X011000000001000 :=
  Done.join (x := xpP6Nz12X011000000001000) (by decide +kernel) pP6Nz12X0110000000010000 pP6Nz12X0110000000010001
private def xpP6Nz12X011000000001001 := xpP6Nz12X01100000000100.child true
private def xpP6Nz12X0110000000010010 := xpP6Nz12X011000000001001.child false
private theorem pP6Nz12X0110000000010010 : Done 16 6 xpP6Nz12X0110000000010010 := ⟨by decide +kernel⟩
private def xpP6Nz12X0110000000010011 := xpP6Nz12X011000000001001.child true
private def xpP6Nz12X01100000000100110 := xpP6Nz12X0110000000010011.child false
private theorem pP6Nz12X01100000000100110 : Done 16 6 xpP6Nz12X01100000000100110 := ⟨by decide +kernel⟩
private def xpP6Nz12X01100000000100111 := xpP6Nz12X0110000000010011.child true
private theorem pP6Nz12X01100000000100111 : Done 16 6 xpP6Nz12X01100000000100111 := ⟨by decide +kernel⟩
private theorem pP6Nz12X0110000000010011 : Done 16 6 xpP6Nz12X0110000000010011 :=
  Done.join (x := xpP6Nz12X0110000000010011) (by decide +kernel) pP6Nz12X01100000000100110 pP6Nz12X01100000000100111
private theorem pP6Nz12X011000000001001 : Done 16 6 xpP6Nz12X011000000001001 :=
  Done.join (x := xpP6Nz12X011000000001001) (by decide +kernel) pP6Nz12X0110000000010010 pP6Nz12X0110000000010011
private theorem pP6Nz12X01100000000100 : Done 16 6 xpP6Nz12X01100000000100 :=
  Done.join (x := xpP6Nz12X01100000000100) (by decide +kernel) pP6Nz12X011000000001000 pP6Nz12X011000000001001
private def xpP6Nz12X01100000000101 := xpP6Nz12X0110000000010.child true
private theorem pP6Nz12X01100000000101 : Done 16 6 xpP6Nz12X01100000000101 := ⟨by decide +kernel⟩
private theorem pP6Nz12X0110000000010 : Done 16 6 xpP6Nz12X0110000000010 :=
  Done.join (x := xpP6Nz12X0110000000010) (by decide +kernel) pP6Nz12X01100000000100 pP6Nz12X01100000000101
private def xpP6Nz12X0110000000011 := xpP6Nz12X011000000001.child true
private def xpP6Nz12X01100000000110 := xpP6Nz12X0110000000011.child false
private theorem pP6Nz12X01100000000110 : Done 16 6 xpP6Nz12X01100000000110 := ⟨by decide +kernel⟩
private def xpP6Nz12X01100000000111 := xpP6Nz12X0110000000011.child true
private theorem pP6Nz12X01100000000111 : Done 16 6 xpP6Nz12X01100000000111 := ⟨by decide +kernel⟩
private theorem pP6Nz12X0110000000011 : Done 16 6 xpP6Nz12X0110000000011 :=
  Done.join (x := xpP6Nz12X0110000000011) (by decide +kernel) pP6Nz12X01100000000110 pP6Nz12X01100000000111
private theorem pP6Nz12X011000000001 : Done 16 6 xpP6Nz12X011000000001 :=
  Done.join (x := xpP6Nz12X011000000001) (by decide +kernel) pP6Nz12X0110000000010 pP6Nz12X0110000000011
private theorem pP6Nz12X01100000000 : Done 16 6 xcheckJobP6NB120 :=
  Done.join (x := xcheckJobP6NB120) (by decide +kernel) pP6Nz12X011000000000 pP6Nz12X011000000001
private def xcheckJobP6NB121 := (((((((((((Job.root (roots false) 6 false ordinary0).child false).child true).child true).child false).child false).child false).child false).child false).child false).child false).child true
private def xpP6Nz12X011000000010 := xcheckJobP6NB121.child false
private theorem pP6Nz12X011000000010 : Done 16 6 xpP6Nz12X011000000010 := ⟨by decide +kernel⟩
private def xpP6Nz12X011000000011 := xcheckJobP6NB121.child true
private def xpP6Nz12X0110000000110 := xpP6Nz12X011000000011.child false
private def xpP6Nz12X01100000001100 := xpP6Nz12X0110000000110.child false
private def xpP6Nz12X011000000011000 := xpP6Nz12X01100000001100.child false
private def xpP6Nz12X0110000000110000 := xpP6Nz12X011000000011000.child false
private theorem pP6Nz12X0110000000110000 : Done 16 6 xpP6Nz12X0110000000110000 := ⟨by decide +kernel⟩
private def xpP6Nz12X0110000000110001 := xpP6Nz12X011000000011000.child true
private def xpP6Nz12X01100000001100010 := xpP6Nz12X0110000000110001.child false
private theorem pP6Nz12X01100000001100010 : Done 16 6 xpP6Nz12X01100000001100010 := ⟨by decide +kernel⟩
private def xpP6Nz12X01100000001100011 := xpP6Nz12X0110000000110001.child true
private theorem pP6Nz12X01100000001100011 : Done 16 6 xpP6Nz12X01100000001100011 := ⟨by decide +kernel⟩
private theorem pP6Nz12X0110000000110001 : Done 16 6 xpP6Nz12X0110000000110001 :=
  Done.join (x := xpP6Nz12X0110000000110001) (by decide +kernel) pP6Nz12X01100000001100010 pP6Nz12X01100000001100011
private theorem pP6Nz12X011000000011000 : Done 16 6 xpP6Nz12X011000000011000 :=
  Done.join (x := xpP6Nz12X011000000011000) (by decide +kernel) pP6Nz12X0110000000110000 pP6Nz12X0110000000110001
private def xpP6Nz12X011000000011001 := xpP6Nz12X01100000001100.child true
private theorem pP6Nz12X011000000011001 : Done 16 6 xpP6Nz12X011000000011001 := ⟨by decide +kernel⟩
private theorem pP6Nz12X01100000001100 : Done 16 6 xpP6Nz12X01100000001100 :=
  Done.join (x := xpP6Nz12X01100000001100) (by decide +kernel) pP6Nz12X011000000011000 pP6Nz12X011000000011001
private def xpP6Nz12X01100000001101 := xpP6Nz12X0110000000110.child true
private theorem pP6Nz12X01100000001101 : Done 16 6 xpP6Nz12X01100000001101 := ⟨by decide +kernel⟩
private theorem pP6Nz12X0110000000110 : Done 16 6 xpP6Nz12X0110000000110 :=
  Done.join (x := xpP6Nz12X0110000000110) (by decide +kernel) pP6Nz12X01100000001100 pP6Nz12X01100000001101
private def xpP6Nz12X0110000000111 := xpP6Nz12X011000000011.child true
private theorem pP6Nz12X0110000000111 : Done 16 6 xpP6Nz12X0110000000111 := ⟨by decide +kernel⟩
private theorem pP6Nz12X011000000011 : Done 16 6 xpP6Nz12X011000000011 :=
  Done.join (x := xpP6Nz12X011000000011) (by decide +kernel) pP6Nz12X0110000000110 pP6Nz12X0110000000111
private theorem pP6Nz12X01100000001 : Done 16 6 xcheckJobP6NB121 :=
  Done.join (x := xcheckJobP6NB121) (by decide +kernel) pP6Nz12X011000000010 pP6Nz12X011000000011
theorem checkJobP6NB12 : Done 16 6 (((((((((((Job.root (roots false) 6 false ordinary0).child false).child true).child true).child false).child false).child false).child false).child false).child false).child false) :=
  Done.join (x := (((((((((((Job.root (roots false) 6 false ordinary0).child false).child true).child true).child false).child false).child false).child false).child false).child false).child false)) (by decide +kernel) pP6Nz12X01100000000 pP6Nz12X01100000001

#print axioms FivePairs.ChartData.checkJobP6NB12

theorem checkJobP6NB13 : Done 16 6 (((((((((((Job.root (roots false) 6 false ordinary0).child false).child true).child true).child false).child false).child false).child false).child false).child false).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP6NB13

theorem checkJobP6NB14 : Done 16 6 ((((((((((Job.root (roots false) 6 false ordinary0).child false).child true).child true).child false).child false).child false).child false).child false).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP6NB14

end FivePairs.ChartData
