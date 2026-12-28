module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP2NB140 := ((((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child true).child false
private def xpP2Nz14X00100010100 := xcheckJobP2NB140.child false
private def xpP2Nz14X001000101000 := xpP2Nz14X00100010100.child false
private def xpP2Nz14X0010001010000 := xpP2Nz14X001000101000.child false
private def xpP2Nz14X00100010100000 := xpP2Nz14X0010001010000.child false
private theorem pP2Nz14X00100010100000 : Done 16 2 xpP2Nz14X00100010100000 := ⟨by decide +kernel⟩
private def xpP2Nz14X00100010100001 := xpP2Nz14X0010001010000.child true
private theorem pP2Nz14X00100010100001 : Done 16 2 xpP2Nz14X00100010100001 := ⟨by decide +kernel⟩
private theorem pP2Nz14X0010001010000 : Done 16 2 xpP2Nz14X0010001010000 :=
  Done.join (x := xpP2Nz14X0010001010000) (by decide +kernel) pP2Nz14X00100010100000 pP2Nz14X00100010100001
private def xpP2Nz14X0010001010001 := xpP2Nz14X001000101000.child true
private theorem pP2Nz14X0010001010001 : Done 16 2 xpP2Nz14X0010001010001 := ⟨by decide +kernel⟩
private theorem pP2Nz14X001000101000 : Done 16 2 xpP2Nz14X001000101000 :=
  Done.join (x := xpP2Nz14X001000101000) (by decide +kernel) pP2Nz14X0010001010000 pP2Nz14X0010001010001
private def xpP2Nz14X001000101001 := xpP2Nz14X00100010100.child true
private theorem pP2Nz14X001000101001 : Done 16 2 xpP2Nz14X001000101001 := ⟨by decide +kernel⟩
private theorem pP2Nz14X00100010100 : Done 16 2 xpP2Nz14X00100010100 :=
  Done.join (x := xpP2Nz14X00100010100) (by decide +kernel) pP2Nz14X001000101000 pP2Nz14X001000101001
private def xpP2Nz14X00100010101 := xcheckJobP2NB140.child true
private def xpP2Nz14X001000101010 := xpP2Nz14X00100010101.child false
private theorem pP2Nz14X001000101010 : Done 16 2 xpP2Nz14X001000101010 := ⟨by decide +kernel⟩
private def xpP2Nz14X001000101011 := xpP2Nz14X00100010101.child true
private theorem pP2Nz14X001000101011 : Done 16 2 xpP2Nz14X001000101011 := ⟨by decide +kernel⟩
private theorem pP2Nz14X00100010101 : Done 16 2 xpP2Nz14X00100010101 :=
  Done.join (x := xpP2Nz14X00100010101) (by decide +kernel) pP2Nz14X001000101010 pP2Nz14X001000101011
private theorem pP2Nz14X0010001010 : Done 16 2 xcheckJobP2NB140 :=
  Done.join (x := xcheckJobP2NB140) (by decide +kernel) pP2Nz14X00100010100 pP2Nz14X00100010101
private def xcheckJobP2NB141 := ((((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child true).child true
private theorem pP2Nz14X0010001011 : Done 16 2 xcheckJobP2NB141 := ⟨by decide +kernel⟩
theorem checkJobP2NB14 : Done 16 2 ((((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child true) :=
  Done.join (x := ((((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child true)) (by decide +kernel) pP2Nz14X0010001010 pP2Nz14X0010001011

#print axioms FivePairs.ChartData.checkJobP2NB14

private def xcheckJobP2NB150 := (((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child true).child false
private def xpP2Nz15X0010001100 := xcheckJobP2NB150.child false
private def xpP2Nz15X00100011000 := xpP2Nz15X0010001100.child false
private def xpP2Nz15X001000110000 := xpP2Nz15X00100011000.child false
private def xpP2Nz15X0010001100000 := xpP2Nz15X001000110000.child false
private theorem pP2Nz15X0010001100000 : Done 16 2 xpP2Nz15X0010001100000 := ⟨by decide +kernel⟩
private def xpP2Nz15X0010001100001 := xpP2Nz15X001000110000.child true
private theorem pP2Nz15X0010001100001 : Done 16 2 xpP2Nz15X0010001100001 := ⟨by decide +kernel⟩
private theorem pP2Nz15X001000110000 : Done 16 2 xpP2Nz15X001000110000 :=
  Done.join (x := xpP2Nz15X001000110000) (by decide +kernel) pP2Nz15X0010001100000 pP2Nz15X0010001100001
private def xpP2Nz15X001000110001 := xpP2Nz15X00100011000.child true
private theorem pP2Nz15X001000110001 : Done 16 2 xpP2Nz15X001000110001 := ⟨by decide +kernel⟩
private theorem pP2Nz15X00100011000 : Done 16 2 xpP2Nz15X00100011000 :=
  Done.join (x := xpP2Nz15X00100011000) (by decide +kernel) pP2Nz15X001000110000 pP2Nz15X001000110001
private def xpP2Nz15X00100011001 := xpP2Nz15X0010001100.child true
private theorem pP2Nz15X00100011001 : Done 16 2 xpP2Nz15X00100011001 := ⟨by decide +kernel⟩
private theorem pP2Nz15X0010001100 : Done 16 2 xpP2Nz15X0010001100 :=
  Done.join (x := xpP2Nz15X0010001100) (by decide +kernel) pP2Nz15X00100011000 pP2Nz15X00100011001
private def xpP2Nz15X0010001101 := xcheckJobP2NB150.child true
private theorem pP2Nz15X0010001101 : Done 16 2 xpP2Nz15X0010001101 := ⟨by decide +kernel⟩
private theorem pP2Nz15X001000110 : Done 16 2 xcheckJobP2NB150 :=
  Done.join (x := xcheckJobP2NB150) (by decide +kernel) pP2Nz15X0010001100 pP2Nz15X0010001101
private def xcheckJobP2NB151 := (((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child true).child true
private def xpP2Nz15X0010001110 := xcheckJobP2NB151.child false
private def xpP2Nz15X00100011100 := xpP2Nz15X0010001110.child false
private def xpP2Nz15X001000111000 := xpP2Nz15X00100011100.child false
private theorem pP2Nz15X001000111000 : Done 16 2 xpP2Nz15X001000111000 := ⟨by decide +kernel⟩
private def xpP2Nz15X001000111001 := xpP2Nz15X00100011100.child true
private theorem pP2Nz15X001000111001 : Done 16 2 xpP2Nz15X001000111001 := ⟨by decide +kernel⟩
private theorem pP2Nz15X00100011100 : Done 16 2 xpP2Nz15X00100011100 :=
  Done.join (x := xpP2Nz15X00100011100) (by decide +kernel) pP2Nz15X001000111000 pP2Nz15X001000111001
private def xpP2Nz15X00100011101 := xpP2Nz15X0010001110.child true
private theorem pP2Nz15X00100011101 : Done 16 2 xpP2Nz15X00100011101 := ⟨by decide +kernel⟩
private theorem pP2Nz15X0010001110 : Done 16 2 xpP2Nz15X0010001110 :=
  Done.join (x := xpP2Nz15X0010001110) (by decide +kernel) pP2Nz15X00100011100 pP2Nz15X00100011101
private def xpP2Nz15X0010001111 := xcheckJobP2NB151.child true
private theorem pP2Nz15X0010001111 : Done 16 2 xpP2Nz15X0010001111 := ⟨by decide +kernel⟩
private theorem pP2Nz15X001000111 : Done 16 2 xcheckJobP2NB151 :=
  Done.join (x := xcheckJobP2NB151) (by decide +kernel) pP2Nz15X0010001110 pP2Nz15X0010001111
theorem checkJobP2NB15 : Done 16 2 (((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child true) :=
  Done.join (x := (((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child true)) (by decide +kernel) pP2Nz15X001000110 pP2Nz15X001000111

#print axioms FivePairs.ChartData.checkJobP2NB15

end FivePairs.ChartData
