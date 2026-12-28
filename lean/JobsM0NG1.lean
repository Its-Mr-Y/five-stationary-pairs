module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM0NB20 := ((((((Job.root (roots true) 0 false ordinary1).child false).child false).child true).child false).child false).child false
private def xpM0Nz2X0010000 := xcheckJobM0NB20.child false
private theorem pM0Nz2X0010000 : Done 16 0 xpM0Nz2X0010000 := ⟨by decide +kernel⟩
private def xpM0Nz2X0010001 := xcheckJobM0NB20.child true
private def xpM0Nz2X00100010 := xpM0Nz2X0010001.child false
private def xpM0Nz2X001000100 := xpM0Nz2X00100010.child false
private def xpM0Nz2X0010001000 := xpM0Nz2X001000100.child false
private theorem pM0Nz2X0010001000 : Done 16 0 xpM0Nz2X0010001000 := ⟨by decide +kernel⟩
private def xpM0Nz2X0010001001 := xpM0Nz2X001000100.child true
private def xpM0Nz2X00100010010 := xpM0Nz2X0010001001.child false
private def xpM0Nz2X001000100100 := xpM0Nz2X00100010010.child false
private def xpM0Nz2X0010001001000 := xpM0Nz2X001000100100.child false
private def xpM0Nz2X00100010010000 := xpM0Nz2X0010001001000.child false
private def xpM0Nz2X001000100100000 := xpM0Nz2X00100010010000.child false
private theorem pM0Nz2X001000100100000 : Done 16 0 xpM0Nz2X001000100100000 := ⟨by decide +kernel⟩
private def xpM0Nz2X001000100100001 := xpM0Nz2X00100010010000.child true
private def xpM0Nz2X0010001001000010 := xpM0Nz2X001000100100001.child false
private theorem pM0Nz2X0010001001000010 : Done 16 0 xpM0Nz2X0010001001000010 := ⟨by decide +kernel⟩
private def xpM0Nz2X0010001001000011 := xpM0Nz2X001000100100001.child true
private theorem pM0Nz2X0010001001000011 : Done 16 0 xpM0Nz2X0010001001000011 := ⟨by decide +kernel⟩
private theorem pM0Nz2X001000100100001 : Done 16 0 xpM0Nz2X001000100100001 :=
  Done.join (x := xpM0Nz2X001000100100001) (by decide +kernel) pM0Nz2X0010001001000010 pM0Nz2X0010001001000011
private theorem pM0Nz2X00100010010000 : Done 16 0 xpM0Nz2X00100010010000 :=
  Done.join (x := xpM0Nz2X00100010010000) (by decide +kernel) pM0Nz2X001000100100000 pM0Nz2X001000100100001
private def xpM0Nz2X00100010010001 := xpM0Nz2X0010001001000.child true
private theorem pM0Nz2X00100010010001 : Done 16 0 xpM0Nz2X00100010010001 := ⟨by decide +kernel⟩
private theorem pM0Nz2X0010001001000 : Done 16 0 xpM0Nz2X0010001001000 :=
  Done.join (x := xpM0Nz2X0010001001000) (by decide +kernel) pM0Nz2X00100010010000 pM0Nz2X00100010010001
private def xpM0Nz2X0010001001001 := xpM0Nz2X001000100100.child true
private theorem pM0Nz2X0010001001001 : Done 16 0 xpM0Nz2X0010001001001 := ⟨by decide +kernel⟩
private theorem pM0Nz2X001000100100 : Done 16 0 xpM0Nz2X001000100100 :=
  Done.join (x := xpM0Nz2X001000100100) (by decide +kernel) pM0Nz2X0010001001000 pM0Nz2X0010001001001
private def xpM0Nz2X001000100101 := xpM0Nz2X00100010010.child true
private def xpM0Nz2X0010001001010 := xpM0Nz2X001000100101.child false
private def xpM0Nz2X00100010010100 := xpM0Nz2X0010001001010.child false
private def xpM0Nz2X001000100101000 := xpM0Nz2X00100010010100.child false
private theorem pM0Nz2X001000100101000 : Done 16 0 xpM0Nz2X001000100101000 := ⟨by decide +kernel⟩
private def xpM0Nz2X001000100101001 := xpM0Nz2X00100010010100.child true
private def xpM0Nz2X0010001001010010 := xpM0Nz2X001000100101001.child false
private theorem pM0Nz2X0010001001010010 : Done 16 0 xpM0Nz2X0010001001010010 := ⟨by decide +kernel⟩
private def xpM0Nz2X0010001001010011 := xpM0Nz2X001000100101001.child true
private theorem pM0Nz2X0010001001010011 : Done 16 0 xpM0Nz2X0010001001010011 := ⟨by decide +kernel⟩
private theorem pM0Nz2X001000100101001 : Done 16 0 xpM0Nz2X001000100101001 :=
  Done.join (x := xpM0Nz2X001000100101001) (by decide +kernel) pM0Nz2X0010001001010010 pM0Nz2X0010001001010011
private theorem pM0Nz2X00100010010100 : Done 16 0 xpM0Nz2X00100010010100 :=
  Done.join (x := xpM0Nz2X00100010010100) (by decide +kernel) pM0Nz2X001000100101000 pM0Nz2X001000100101001
private def xpM0Nz2X00100010010101 := xpM0Nz2X0010001001010.child true
private theorem pM0Nz2X00100010010101 : Done 16 0 xpM0Nz2X00100010010101 := ⟨by decide +kernel⟩
private theorem pM0Nz2X0010001001010 : Done 16 0 xpM0Nz2X0010001001010 :=
  Done.join (x := xpM0Nz2X0010001001010) (by decide +kernel) pM0Nz2X00100010010100 pM0Nz2X00100010010101
private def xpM0Nz2X0010001001011 := xpM0Nz2X001000100101.child true
private theorem pM0Nz2X0010001001011 : Done 16 0 xpM0Nz2X0010001001011 := ⟨by decide +kernel⟩
private theorem pM0Nz2X001000100101 : Done 16 0 xpM0Nz2X001000100101 :=
  Done.join (x := xpM0Nz2X001000100101) (by decide +kernel) pM0Nz2X0010001001010 pM0Nz2X0010001001011
private theorem pM0Nz2X00100010010 : Done 16 0 xpM0Nz2X00100010010 :=
  Done.join (x := xpM0Nz2X00100010010) (by decide +kernel) pM0Nz2X001000100100 pM0Nz2X001000100101
private def xpM0Nz2X00100010011 := xpM0Nz2X0010001001.child true
private def xpM0Nz2X001000100110 := xpM0Nz2X00100010011.child false
private def xpM0Nz2X0010001001100 := xpM0Nz2X001000100110.child false
private def xpM0Nz2X00100010011000 := xpM0Nz2X0010001001100.child false
private def xpM0Nz2X001000100110000 := xpM0Nz2X00100010011000.child false
private theorem pM0Nz2X001000100110000 : Done 16 0 xpM0Nz2X001000100110000 := ⟨by decide +kernel⟩
private def xpM0Nz2X001000100110001 := xpM0Nz2X00100010011000.child true
private theorem pM0Nz2X001000100110001 : Done 16 0 xpM0Nz2X001000100110001 := ⟨by decide +kernel⟩
private theorem pM0Nz2X00100010011000 : Done 16 0 xpM0Nz2X00100010011000 :=
  Done.join (x := xpM0Nz2X00100010011000) (by decide +kernel) pM0Nz2X001000100110000 pM0Nz2X001000100110001
private def xpM0Nz2X00100010011001 := xpM0Nz2X0010001001100.child true
private theorem pM0Nz2X00100010011001 : Done 16 0 xpM0Nz2X00100010011001 := ⟨by decide +kernel⟩
private theorem pM0Nz2X0010001001100 : Done 16 0 xpM0Nz2X0010001001100 :=
  Done.join (x := xpM0Nz2X0010001001100) (by decide +kernel) pM0Nz2X00100010011000 pM0Nz2X00100010011001
private def xpM0Nz2X0010001001101 := xpM0Nz2X001000100110.child true
private theorem pM0Nz2X0010001001101 : Done 16 0 xpM0Nz2X0010001001101 := ⟨by decide +kernel⟩
private theorem pM0Nz2X001000100110 : Done 16 0 xpM0Nz2X001000100110 :=
  Done.join (x := xpM0Nz2X001000100110) (by decide +kernel) pM0Nz2X0010001001100 pM0Nz2X0010001001101
private def xpM0Nz2X001000100111 := xpM0Nz2X00100010011.child true
private def xpM0Nz2X0010001001110 := xpM0Nz2X001000100111.child false
private def xpM0Nz2X00100010011100 := xpM0Nz2X0010001001110.child false
private def xpM0Nz2X001000100111000 := xpM0Nz2X00100010011100.child false
private theorem pM0Nz2X001000100111000 : Done 16 0 xpM0Nz2X001000100111000 := ⟨by decide +kernel⟩
private def xpM0Nz2X001000100111001 := xpM0Nz2X00100010011100.child true
private theorem pM0Nz2X001000100111001 : Done 16 0 xpM0Nz2X001000100111001 := ⟨by decide +kernel⟩
private theorem pM0Nz2X00100010011100 : Done 16 0 xpM0Nz2X00100010011100 :=
  Done.join (x := xpM0Nz2X00100010011100) (by decide +kernel) pM0Nz2X001000100111000 pM0Nz2X001000100111001
private def xpM0Nz2X00100010011101 := xpM0Nz2X0010001001110.child true
private theorem pM0Nz2X00100010011101 : Done 16 0 xpM0Nz2X00100010011101 := ⟨by decide +kernel⟩
private theorem pM0Nz2X0010001001110 : Done 16 0 xpM0Nz2X0010001001110 :=
  Done.join (x := xpM0Nz2X0010001001110) (by decide +kernel) pM0Nz2X00100010011100 pM0Nz2X00100010011101
private def xpM0Nz2X0010001001111 := xpM0Nz2X001000100111.child true
private theorem pM0Nz2X0010001001111 : Done 16 0 xpM0Nz2X0010001001111 := ⟨by decide +kernel⟩
private theorem pM0Nz2X001000100111 : Done 16 0 xpM0Nz2X001000100111 :=
  Done.join (x := xpM0Nz2X001000100111) (by decide +kernel) pM0Nz2X0010001001110 pM0Nz2X0010001001111
private theorem pM0Nz2X00100010011 : Done 16 0 xpM0Nz2X00100010011 :=
  Done.join (x := xpM0Nz2X00100010011) (by decide +kernel) pM0Nz2X001000100110 pM0Nz2X001000100111
private theorem pM0Nz2X0010001001 : Done 16 0 xpM0Nz2X0010001001 :=
  Done.join (x := xpM0Nz2X0010001001) (by decide +kernel) pM0Nz2X00100010010 pM0Nz2X00100010011
private theorem pM0Nz2X001000100 : Done 16 0 xpM0Nz2X001000100 :=
  Done.join (x := xpM0Nz2X001000100) (by decide +kernel) pM0Nz2X0010001000 pM0Nz2X0010001001
private def xpM0Nz2X001000101 := xpM0Nz2X00100010.child true
private theorem pM0Nz2X001000101 : Done 16 0 xpM0Nz2X001000101 := ⟨by decide +kernel⟩
private theorem pM0Nz2X00100010 : Done 16 0 xpM0Nz2X00100010 :=
  Done.join (x := xpM0Nz2X00100010) (by decide +kernel) pM0Nz2X001000100 pM0Nz2X001000101
private def xpM0Nz2X00100011 := xpM0Nz2X0010001.child true
private def xpM0Nz2X001000110 := xpM0Nz2X00100011.child false
private def xpM0Nz2X0010001100 := xpM0Nz2X001000110.child false
private theorem pM0Nz2X0010001100 : Done 16 0 xpM0Nz2X0010001100 := ⟨by decide +kernel⟩
private def xpM0Nz2X0010001101 := xpM0Nz2X001000110.child true
private def xpM0Nz2X00100011010 := xpM0Nz2X0010001101.child false
private theorem pM0Nz2X00100011010 : Done 16 0 xpM0Nz2X00100011010 := ⟨by decide +kernel⟩
private def xpM0Nz2X00100011011 := xpM0Nz2X0010001101.child true
private theorem pM0Nz2X00100011011 : Done 16 0 xpM0Nz2X00100011011 := ⟨by decide +kernel⟩
private theorem pM0Nz2X0010001101 : Done 16 0 xpM0Nz2X0010001101 :=
  Done.join (x := xpM0Nz2X0010001101) (by decide +kernel) pM0Nz2X00100011010 pM0Nz2X00100011011
private theorem pM0Nz2X001000110 : Done 16 0 xpM0Nz2X001000110 :=
  Done.join (x := xpM0Nz2X001000110) (by decide +kernel) pM0Nz2X0010001100 pM0Nz2X0010001101
private def xpM0Nz2X001000111 := xpM0Nz2X00100011.child true
private theorem pM0Nz2X001000111 : Done 16 0 xpM0Nz2X001000111 := ⟨by decide +kernel⟩
private theorem pM0Nz2X00100011 : Done 16 0 xpM0Nz2X00100011 :=
  Done.join (x := xpM0Nz2X00100011) (by decide +kernel) pM0Nz2X001000110 pM0Nz2X001000111
private theorem pM0Nz2X0010001 : Done 16 0 xpM0Nz2X0010001 :=
  Done.join (x := xpM0Nz2X0010001) (by decide +kernel) pM0Nz2X00100010 pM0Nz2X00100011
private theorem pM0Nz2X001000 : Done 16 0 xcheckJobM0NB20 :=
  Done.join (x := xcheckJobM0NB20) (by decide +kernel) pM0Nz2X0010000 pM0Nz2X0010001
private def xcheckJobM0NB21 := ((((((Job.root (roots true) 0 false ordinary1).child false).child false).child true).child false).child false).child true
private theorem pM0Nz2X001001 : Done 16 0 xcheckJobM0NB21 := ⟨by decide +kernel⟩
theorem checkJobM0NB2 : Done 16 0 ((((((Job.root (roots true) 0 false ordinary1).child false).child false).child true).child false).child false) :=
  Done.join (x := ((((((Job.root (roots true) 0 false ordinary1).child false).child false).child true).child false).child false)) (by decide +kernel) pM0Nz2X001000 pM0Nz2X001001

#print axioms FivePairs.ChartData.checkJobM0NB2

private def xcheckJobM0NB30 := ((((((Job.root (roots true) 0 false ordinary1).child false).child false).child true).child false).child true).child false
private def xpM0Nz3X0010100 := xcheckJobM0NB30.child false
private theorem pM0Nz3X0010100 : Done 16 0 xpM0Nz3X0010100 := ⟨by decide +kernel⟩
private def xpM0Nz3X0010101 := xcheckJobM0NB30.child true
private theorem pM0Nz3X0010101 : Done 16 0 xpM0Nz3X0010101 := ⟨by decide +kernel⟩
private theorem pM0Nz3X001010 : Done 16 0 xcheckJobM0NB30 :=
  Done.join (x := xcheckJobM0NB30) (by decide +kernel) pM0Nz3X0010100 pM0Nz3X0010101
private def xcheckJobM0NB31 := ((((((Job.root (roots true) 0 false ordinary1).child false).child false).child true).child false).child true).child true
private theorem pM0Nz3X001011 : Done 16 0 xcheckJobM0NB31 := ⟨by decide +kernel⟩
theorem checkJobM0NB3 : Done 16 0 ((((((Job.root (roots true) 0 false ordinary1).child false).child false).child true).child false).child true) :=
  Done.join (x := ((((((Job.root (roots true) 0 false ordinary1).child false).child false).child true).child false).child true)) (by decide +kernel) pM0Nz3X001010 pM0Nz3X001011

#print axioms FivePairs.ChartData.checkJobM0NB3

theorem checkJobM0NB4 : Done 16 0 (((((Job.root (roots true) 0 false ordinary1).child false).child false).child true).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0NB4

end FivePairs.ChartData
