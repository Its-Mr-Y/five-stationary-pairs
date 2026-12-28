module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP0NB70 := ((((((((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false).child true).child true).child false
private def xpP0Nz7X0010001001100 := xcheckJobP0NB70.child false
private def xpP0Nz7X00100010011000 := xpP0Nz7X0010001001100.child false
private def xpP0Nz7X001000100110000 := xpP0Nz7X00100010011000.child false
private theorem pP0Nz7X001000100110000 : Done 16 0 xpP0Nz7X001000100110000 := ⟨by decide +kernel⟩
private def xpP0Nz7X001000100110001 := xpP0Nz7X00100010011000.child true
private theorem pP0Nz7X001000100110001 : Done 16 0 xpP0Nz7X001000100110001 := ⟨by decide +kernel⟩
private theorem pP0Nz7X00100010011000 : Done 16 0 xpP0Nz7X00100010011000 :=
  Done.join (x := xpP0Nz7X00100010011000) (by decide +kernel) pP0Nz7X001000100110000 pP0Nz7X001000100110001
private def xpP0Nz7X00100010011001 := xpP0Nz7X0010001001100.child true
private theorem pP0Nz7X00100010011001 : Done 16 0 xpP0Nz7X00100010011001 := ⟨by decide +kernel⟩
private theorem pP0Nz7X0010001001100 : Done 16 0 xpP0Nz7X0010001001100 :=
  Done.join (x := xpP0Nz7X0010001001100) (by decide +kernel) pP0Nz7X00100010011000 pP0Nz7X00100010011001
private def xpP0Nz7X0010001001101 := xcheckJobP0NB70.child true
private def xpP0Nz7X00100010011010 := xpP0Nz7X0010001001101.child false
private def xpP0Nz7X001000100110100 := xpP0Nz7X00100010011010.child false
private theorem pP0Nz7X001000100110100 : Done 16 0 xpP0Nz7X001000100110100 := ⟨by decide +kernel⟩
private def xpP0Nz7X001000100110101 := xpP0Nz7X00100010011010.child true
private theorem pP0Nz7X001000100110101 : Done 16 0 xpP0Nz7X001000100110101 := ⟨by decide +kernel⟩
private theorem pP0Nz7X00100010011010 : Done 16 0 xpP0Nz7X00100010011010 :=
  Done.join (x := xpP0Nz7X00100010011010) (by decide +kernel) pP0Nz7X001000100110100 pP0Nz7X001000100110101
private def xpP0Nz7X00100010011011 := xpP0Nz7X0010001001101.child true
private theorem pP0Nz7X00100010011011 : Done 16 0 xpP0Nz7X00100010011011 := ⟨by decide +kernel⟩
private theorem pP0Nz7X0010001001101 : Done 16 0 xpP0Nz7X0010001001101 :=
  Done.join (x := xpP0Nz7X0010001001101) (by decide +kernel) pP0Nz7X00100010011010 pP0Nz7X00100010011011
private theorem pP0Nz7X001000100110 : Done 16 0 xcheckJobP0NB70 :=
  Done.join (x := xcheckJobP0NB70) (by decide +kernel) pP0Nz7X0010001001100 pP0Nz7X0010001001101
private def xcheckJobP0NB71 := ((((((((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false).child true).child true).child true
private def xpP0Nz7X0010001001110 := xcheckJobP0NB71.child false
private def xpP0Nz7X00100010011100 := xpP0Nz7X0010001001110.child false
private def xpP0Nz7X001000100111000 := xpP0Nz7X00100010011100.child false
private theorem pP0Nz7X001000100111000 : Done 16 0 xpP0Nz7X001000100111000 := ⟨by decide +kernel⟩
private def xpP0Nz7X001000100111001 := xpP0Nz7X00100010011100.child true
private theorem pP0Nz7X001000100111001 : Done 16 0 xpP0Nz7X001000100111001 := ⟨by decide +kernel⟩
private theorem pP0Nz7X00100010011100 : Done 16 0 xpP0Nz7X00100010011100 :=
  Done.join (x := xpP0Nz7X00100010011100) (by decide +kernel) pP0Nz7X001000100111000 pP0Nz7X001000100111001
private def xpP0Nz7X00100010011101 := xpP0Nz7X0010001001110.child true
private theorem pP0Nz7X00100010011101 : Done 16 0 xpP0Nz7X00100010011101 := ⟨by decide +kernel⟩
private theorem pP0Nz7X0010001001110 : Done 16 0 xpP0Nz7X0010001001110 :=
  Done.join (x := xpP0Nz7X0010001001110) (by decide +kernel) pP0Nz7X00100010011100 pP0Nz7X00100010011101
private def xpP0Nz7X0010001001111 := xcheckJobP0NB71.child true
private theorem pP0Nz7X0010001001111 : Done 16 0 xpP0Nz7X0010001001111 := ⟨by decide +kernel⟩
private theorem pP0Nz7X001000100111 : Done 16 0 xcheckJobP0NB71 :=
  Done.join (x := xcheckJobP0NB71) (by decide +kernel) pP0Nz7X0010001001110 pP0Nz7X0010001001111
theorem checkJobP0NB7 : Done 16 0 ((((((((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false).child true).child true) :=
  Done.join (x := ((((((((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false).child true).child true)) (by decide +kernel) pP0Nz7X001000100110 pP0Nz7X001000100111

#print axioms FivePairs.ChartData.checkJobP0NB7

private def xcheckJobP0NB80 := ((((((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child true).child false
private theorem pP0Nz8X0010001010 : Done 16 0 xcheckJobP0NB80 := ⟨by decide +kernel⟩
private def xcheckJobP0NB81 := ((((((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child true).child true
private def xpP0Nz8X00100010110 := xcheckJobP0NB81.child false
private theorem pP0Nz8X00100010110 : Done 16 0 xpP0Nz8X00100010110 := ⟨by decide +kernel⟩
private def xpP0Nz8X00100010111 := xcheckJobP0NB81.child true
private theorem pP0Nz8X00100010111 : Done 16 0 xpP0Nz8X00100010111 := ⟨by decide +kernel⟩
private theorem pP0Nz8X0010001011 : Done 16 0 xcheckJobP0NB81 :=
  Done.join (x := xcheckJobP0NB81) (by decide +kernel) pP0Nz8X00100010110 pP0Nz8X00100010111
theorem checkJobP0NB8 : Done 16 0 ((((((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child true) :=
  Done.join (x := ((((((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child true)) (by decide +kernel) pP0Nz8X0010001010 pP0Nz8X0010001011

#print axioms FivePairs.ChartData.checkJobP0NB8

private def xcheckJobP0NB90 := (((((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child true).child false
private def xpP0Nz9X0010001100 := xcheckJobP0NB90.child false
private theorem pP0Nz9X0010001100 : Done 16 0 xpP0Nz9X0010001100 := ⟨by decide +kernel⟩
private def xpP0Nz9X0010001101 := xcheckJobP0NB90.child true
private def xpP0Nz9X00100011010 := xpP0Nz9X0010001101.child false
private theorem pP0Nz9X00100011010 : Done 16 0 xpP0Nz9X00100011010 := ⟨by decide +kernel⟩
private def xpP0Nz9X00100011011 := xpP0Nz9X0010001101.child true
private theorem pP0Nz9X00100011011 : Done 16 0 xpP0Nz9X00100011011 := ⟨by decide +kernel⟩
private theorem pP0Nz9X0010001101 : Done 16 0 xpP0Nz9X0010001101 :=
  Done.join (x := xpP0Nz9X0010001101) (by decide +kernel) pP0Nz9X00100011010 pP0Nz9X00100011011
private theorem pP0Nz9X001000110 : Done 16 0 xcheckJobP0NB90 :=
  Done.join (x := xcheckJobP0NB90) (by decide +kernel) pP0Nz9X0010001100 pP0Nz9X0010001101
private def xcheckJobP0NB91 := (((((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child true).child true
private def xpP0Nz9X0010001110 := xcheckJobP0NB91.child false
private def xpP0Nz9X00100011100 := xpP0Nz9X0010001110.child false
private theorem pP0Nz9X00100011100 : Done 16 0 xpP0Nz9X00100011100 := ⟨by decide +kernel⟩
private def xpP0Nz9X00100011101 := xpP0Nz9X0010001110.child true
private theorem pP0Nz9X00100011101 : Done 16 0 xpP0Nz9X00100011101 := ⟨by decide +kernel⟩
private theorem pP0Nz9X0010001110 : Done 16 0 xpP0Nz9X0010001110 :=
  Done.join (x := xpP0Nz9X0010001110) (by decide +kernel) pP0Nz9X00100011100 pP0Nz9X00100011101
private def xpP0Nz9X0010001111 := xcheckJobP0NB91.child true
private theorem pP0Nz9X0010001111 : Done 16 0 xpP0Nz9X0010001111 := ⟨by decide +kernel⟩
private theorem pP0Nz9X001000111 : Done 16 0 xcheckJobP0NB91 :=
  Done.join (x := xcheckJobP0NB91) (by decide +kernel) pP0Nz9X0010001110 pP0Nz9X0010001111
theorem checkJobP0NB9 : Done 16 0 (((((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child true) :=
  Done.join (x := (((((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child true)) (by decide +kernel) pP0Nz9X001000110 pP0Nz9X001000111

#print axioms FivePairs.ChartData.checkJobP0NB9

private def xcheckJobP0NB100 := (((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child false).child true).child false
private theorem pP0Nz10X0010010 : Done 16 0 xcheckJobP0NB100 := ⟨by decide +kernel⟩
private def xcheckJobP0NB101 := (((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child false).child true).child true
private def xpP0Nz10X00100110 := xcheckJobP0NB101.child false
private def xpP0Nz10X001001100 := xpP0Nz10X00100110.child false
private theorem pP0Nz10X001001100 : Done 16 0 xpP0Nz10X001001100 := ⟨by decide +kernel⟩
private def xpP0Nz10X001001101 := xpP0Nz10X00100110.child true
private theorem pP0Nz10X001001101 : Done 16 0 xpP0Nz10X001001101 := ⟨by decide +kernel⟩
private theorem pP0Nz10X00100110 : Done 16 0 xpP0Nz10X00100110 :=
  Done.join (x := xpP0Nz10X00100110) (by decide +kernel) pP0Nz10X001001100 pP0Nz10X001001101
private def xpP0Nz10X00100111 := xcheckJobP0NB101.child true
private theorem pP0Nz10X00100111 : Done 16 0 xpP0Nz10X00100111 := ⟨by decide +kernel⟩
private theorem pP0Nz10X0010011 : Done 16 0 xcheckJobP0NB101 :=
  Done.join (x := xcheckJobP0NB101) (by decide +kernel) pP0Nz10X00100110 pP0Nz10X00100111
theorem checkJobP0NB10 : Done 16 0 (((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child false).child true) :=
  Done.join (x := (((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child false).child true)) (by decide +kernel) pP0Nz10X0010010 pP0Nz10X0010011

#print axioms FivePairs.ChartData.checkJobP0NB10

end FivePairs.ChartData
