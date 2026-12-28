module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP0PB70 := ((((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false).child true).child true).child false
private def xpP0Pz7X0010001001100 := xcheckJobP0PB70.child false
private def xpP0Pz7X00100010011000 := xpP0Pz7X0010001001100.child false
private def xpP0Pz7X001000100110000 := xpP0Pz7X00100010011000.child false
private theorem pP0Pz7X001000100110000 : Done 16 0 xpP0Pz7X001000100110000 := ⟨by decide +kernel⟩
private def xpP0Pz7X001000100110001 := xpP0Pz7X00100010011000.child true
private theorem pP0Pz7X001000100110001 : Done 16 0 xpP0Pz7X001000100110001 := ⟨by decide +kernel⟩
private theorem pP0Pz7X00100010011000 : Done 16 0 xpP0Pz7X00100010011000 :=
  Done.join (x := xpP0Pz7X00100010011000) (by decide +kernel) pP0Pz7X001000100110000 pP0Pz7X001000100110001
private def xpP0Pz7X00100010011001 := xpP0Pz7X0010001001100.child true
private theorem pP0Pz7X00100010011001 : Done 16 0 xpP0Pz7X00100010011001 := ⟨by decide +kernel⟩
private theorem pP0Pz7X0010001001100 : Done 16 0 xpP0Pz7X0010001001100 :=
  Done.join (x := xpP0Pz7X0010001001100) (by decide +kernel) pP0Pz7X00100010011000 pP0Pz7X00100010011001
private def xpP0Pz7X0010001001101 := xcheckJobP0PB70.child true
private def xpP0Pz7X00100010011010 := xpP0Pz7X0010001001101.child false
private def xpP0Pz7X001000100110100 := xpP0Pz7X00100010011010.child false
private theorem pP0Pz7X001000100110100 : Done 16 0 xpP0Pz7X001000100110100 := ⟨by decide +kernel⟩
private def xpP0Pz7X001000100110101 := xpP0Pz7X00100010011010.child true
private theorem pP0Pz7X001000100110101 : Done 16 0 xpP0Pz7X001000100110101 := ⟨by decide +kernel⟩
private theorem pP0Pz7X00100010011010 : Done 16 0 xpP0Pz7X00100010011010 :=
  Done.join (x := xpP0Pz7X00100010011010) (by decide +kernel) pP0Pz7X001000100110100 pP0Pz7X001000100110101
private def xpP0Pz7X00100010011011 := xpP0Pz7X0010001001101.child true
private theorem pP0Pz7X00100010011011 : Done 16 0 xpP0Pz7X00100010011011 := ⟨by decide +kernel⟩
private theorem pP0Pz7X0010001001101 : Done 16 0 xpP0Pz7X0010001001101 :=
  Done.join (x := xpP0Pz7X0010001001101) (by decide +kernel) pP0Pz7X00100010011010 pP0Pz7X00100010011011
private theorem pP0Pz7X001000100110 : Done 16 0 xcheckJobP0PB70 :=
  Done.join (x := xcheckJobP0PB70) (by decide +kernel) pP0Pz7X0010001001100 pP0Pz7X0010001001101
private def xcheckJobP0PB71 := ((((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false).child true).child true).child true
private def xpP0Pz7X0010001001110 := xcheckJobP0PB71.child false
private def xpP0Pz7X00100010011100 := xpP0Pz7X0010001001110.child false
private def xpP0Pz7X001000100111000 := xpP0Pz7X00100010011100.child false
private theorem pP0Pz7X001000100111000 : Done 16 0 xpP0Pz7X001000100111000 := ⟨by decide +kernel⟩
private def xpP0Pz7X001000100111001 := xpP0Pz7X00100010011100.child true
private theorem pP0Pz7X001000100111001 : Done 16 0 xpP0Pz7X001000100111001 := ⟨by decide +kernel⟩
private theorem pP0Pz7X00100010011100 : Done 16 0 xpP0Pz7X00100010011100 :=
  Done.join (x := xpP0Pz7X00100010011100) (by decide +kernel) pP0Pz7X001000100111000 pP0Pz7X001000100111001
private def xpP0Pz7X00100010011101 := xpP0Pz7X0010001001110.child true
private theorem pP0Pz7X00100010011101 : Done 16 0 xpP0Pz7X00100010011101 := ⟨by decide +kernel⟩
private theorem pP0Pz7X0010001001110 : Done 16 0 xpP0Pz7X0010001001110 :=
  Done.join (x := xpP0Pz7X0010001001110) (by decide +kernel) pP0Pz7X00100010011100 pP0Pz7X00100010011101
private def xpP0Pz7X0010001001111 := xcheckJobP0PB71.child true
private theorem pP0Pz7X0010001001111 : Done 16 0 xpP0Pz7X0010001001111 := ⟨by decide +kernel⟩
private theorem pP0Pz7X001000100111 : Done 16 0 xcheckJobP0PB71 :=
  Done.join (x := xcheckJobP0PB71) (by decide +kernel) pP0Pz7X0010001001110 pP0Pz7X0010001001111
theorem checkJobP0PB7 : Done 16 0 ((((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false).child true).child true) :=
  Done.join (x := ((((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false).child true).child true)) (by decide +kernel) pP0Pz7X001000100110 pP0Pz7X001000100111

#print axioms FivePairs.ChartData.checkJobP0PB7

private def xcheckJobP0PB80 := ((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child true).child false
private theorem pP0Pz8X0010001010 : Done 16 0 xcheckJobP0PB80 := ⟨by decide +kernel⟩
private def xcheckJobP0PB81 := ((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child true).child true
private def xpP0Pz8X00100010110 := xcheckJobP0PB81.child false
private theorem pP0Pz8X00100010110 : Done 16 0 xpP0Pz8X00100010110 := ⟨by decide +kernel⟩
private def xpP0Pz8X00100010111 := xcheckJobP0PB81.child true
private theorem pP0Pz8X00100010111 : Done 16 0 xpP0Pz8X00100010111 := ⟨by decide +kernel⟩
private theorem pP0Pz8X0010001011 : Done 16 0 xcheckJobP0PB81 :=
  Done.join (x := xcheckJobP0PB81) (by decide +kernel) pP0Pz8X00100010110 pP0Pz8X00100010111
theorem checkJobP0PB8 : Done 16 0 ((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child true) :=
  Done.join (x := ((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child true)) (by decide +kernel) pP0Pz8X0010001010 pP0Pz8X0010001011

#print axioms FivePairs.ChartData.checkJobP0PB8

private def xcheckJobP0PB90 := (((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child true).child false
private def xpP0Pz9X0010001100 := xcheckJobP0PB90.child false
private theorem pP0Pz9X0010001100 : Done 16 0 xpP0Pz9X0010001100 := ⟨by decide +kernel⟩
private def xpP0Pz9X0010001101 := xcheckJobP0PB90.child true
private def xpP0Pz9X00100011010 := xpP0Pz9X0010001101.child false
private theorem pP0Pz9X00100011010 : Done 16 0 xpP0Pz9X00100011010 := ⟨by decide +kernel⟩
private def xpP0Pz9X00100011011 := xpP0Pz9X0010001101.child true
private theorem pP0Pz9X00100011011 : Done 16 0 xpP0Pz9X00100011011 := ⟨by decide +kernel⟩
private theorem pP0Pz9X0010001101 : Done 16 0 xpP0Pz9X0010001101 :=
  Done.join (x := xpP0Pz9X0010001101) (by decide +kernel) pP0Pz9X00100011010 pP0Pz9X00100011011
private theorem pP0Pz9X001000110 : Done 16 0 xcheckJobP0PB90 :=
  Done.join (x := xcheckJobP0PB90) (by decide +kernel) pP0Pz9X0010001100 pP0Pz9X0010001101
private def xcheckJobP0PB91 := (((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child true).child true
private def xpP0Pz9X0010001110 := xcheckJobP0PB91.child false
private theorem pP0Pz9X0010001110 : Done 16 0 xpP0Pz9X0010001110 := ⟨by decide +kernel⟩
private def xpP0Pz9X0010001111 := xcheckJobP0PB91.child true
private theorem pP0Pz9X0010001111 : Done 16 0 xpP0Pz9X0010001111 := ⟨by decide +kernel⟩
private theorem pP0Pz9X001000111 : Done 16 0 xcheckJobP0PB91 :=
  Done.join (x := xcheckJobP0PB91) (by decide +kernel) pP0Pz9X0010001110 pP0Pz9X0010001111
theorem checkJobP0PB9 : Done 16 0 (((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child true) :=
  Done.join (x := (((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child true)) (by decide +kernel) pP0Pz9X001000110 pP0Pz9X001000111

#print axioms FivePairs.ChartData.checkJobP0PB9

private def xcheckJobP0PB100 := (((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child true).child false
private theorem pP0Pz10X0010010 : Done 16 0 xcheckJobP0PB100 := ⟨by decide +kernel⟩
private def xcheckJobP0PB101 := (((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child true).child true
private def xpP0Pz10X00100110 := xcheckJobP0PB101.child false
private def xpP0Pz10X001001100 := xpP0Pz10X00100110.child false
private theorem pP0Pz10X001001100 : Done 16 0 xpP0Pz10X001001100 := ⟨by decide +kernel⟩
private def xpP0Pz10X001001101 := xpP0Pz10X00100110.child true
private theorem pP0Pz10X001001101 : Done 16 0 xpP0Pz10X001001101 := ⟨by decide +kernel⟩
private theorem pP0Pz10X00100110 : Done 16 0 xpP0Pz10X00100110 :=
  Done.join (x := xpP0Pz10X00100110) (by decide +kernel) pP0Pz10X001001100 pP0Pz10X001001101
private def xpP0Pz10X00100111 := xcheckJobP0PB101.child true
private theorem pP0Pz10X00100111 : Done 16 0 xpP0Pz10X00100111 := ⟨by decide +kernel⟩
private theorem pP0Pz10X0010011 : Done 16 0 xcheckJobP0PB101 :=
  Done.join (x := xcheckJobP0PB101) (by decide +kernel) pP0Pz10X00100110 pP0Pz10X00100111
theorem checkJobP0PB10 : Done 16 0 (((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child true) :=
  Done.join (x := (((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child true)) (by decide +kernel) pP0Pz10X0010010 pP0Pz10X0010011

#print axioms FivePairs.ChartData.checkJobP0PB10

end FivePairs.ChartData
