module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP0PB00 := ((((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child false).child false
private def xpP0Pz0X0000001001000 := xcheckJobP0PB00.child false
private def xpP0Pz0X00000010010000 := xpP0Pz0X0000001001000.child false
private def xpP0Pz0X000000100100000 := xpP0Pz0X00000010010000.child false
private theorem pP0Pz0X000000100100000 : Done 16 0 xpP0Pz0X000000100100000 := ⟨by decide +kernel⟩
private def xpP0Pz0X000000100100001 := xpP0Pz0X00000010010000.child true
private def xpP0Pz0X0000001001000010 := xpP0Pz0X000000100100001.child false
private theorem pP0Pz0X0000001001000010 : Done 16 0 xpP0Pz0X0000001001000010 := ⟨by decide +kernel⟩
private def xpP0Pz0X0000001001000011 := xpP0Pz0X000000100100001.child true
private def xpP0Pz0X00000010010000110 := xpP0Pz0X0000001001000011.child false
private theorem pP0Pz0X00000010010000110 : Done 16 0 xpP0Pz0X00000010010000110 := ⟨by decide +kernel⟩
private def xpP0Pz0X00000010010000111 := xpP0Pz0X0000001001000011.child true
private theorem pP0Pz0X00000010010000111 : Done 16 0 xpP0Pz0X00000010010000111 := ⟨by decide +kernel⟩
private theorem pP0Pz0X0000001001000011 : Done 16 0 xpP0Pz0X0000001001000011 :=
  Done.join (x := xpP0Pz0X0000001001000011) (by decide +kernel) pP0Pz0X00000010010000110 pP0Pz0X00000010010000111
private theorem pP0Pz0X000000100100001 : Done 16 0 xpP0Pz0X000000100100001 :=
  Done.join (x := xpP0Pz0X000000100100001) (by decide +kernel) pP0Pz0X0000001001000010 pP0Pz0X0000001001000011
private theorem pP0Pz0X00000010010000 : Done 16 0 xpP0Pz0X00000010010000 :=
  Done.join (x := xpP0Pz0X00000010010000) (by decide +kernel) pP0Pz0X000000100100000 pP0Pz0X000000100100001
private def xpP0Pz0X00000010010001 := xpP0Pz0X0000001001000.child true
private theorem pP0Pz0X00000010010001 : Done 16 0 xpP0Pz0X00000010010001 := ⟨by decide +kernel⟩
private theorem pP0Pz0X0000001001000 : Done 16 0 xpP0Pz0X0000001001000 :=
  Done.join (x := xpP0Pz0X0000001001000) (by decide +kernel) pP0Pz0X00000010010000 pP0Pz0X00000010010001
private def xpP0Pz0X0000001001001 := xcheckJobP0PB00.child true
private theorem pP0Pz0X0000001001001 : Done 16 0 xpP0Pz0X0000001001001 := ⟨by decide +kernel⟩
private theorem pP0Pz0X000000100100 : Done 16 0 xcheckJobP0PB00 :=
  Done.join (x := xcheckJobP0PB00) (by decide +kernel) pP0Pz0X0000001001000 pP0Pz0X0000001001001
private def xcheckJobP0PB01 := ((((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child false).child true
private def xpP0Pz0X0000001001010 := xcheckJobP0PB01.child false
private def xpP0Pz0X00000010010100 := xpP0Pz0X0000001001010.child false
private def xpP0Pz0X000000100101000 := xpP0Pz0X00000010010100.child false
private def xpP0Pz0X0000001001010000 := xpP0Pz0X000000100101000.child false
private theorem pP0Pz0X0000001001010000 : Done 16 0 xpP0Pz0X0000001001010000 := ⟨by decide +kernel⟩
private def xpP0Pz0X0000001001010001 := xpP0Pz0X000000100101000.child true
private theorem pP0Pz0X0000001001010001 : Done 16 0 xpP0Pz0X0000001001010001 := ⟨by decide +kernel⟩
private theorem pP0Pz0X000000100101000 : Done 16 0 xpP0Pz0X000000100101000 :=
  Done.join (x := xpP0Pz0X000000100101000) (by decide +kernel) pP0Pz0X0000001001010000 pP0Pz0X0000001001010001
private def xpP0Pz0X000000100101001 := xpP0Pz0X00000010010100.child true
private def xpP0Pz0X0000001001010010 := xpP0Pz0X000000100101001.child false
private def xpP0Pz0X00000010010100100 := xpP0Pz0X0000001001010010.child false
private theorem pP0Pz0X00000010010100100 : Done 16 0 xpP0Pz0X00000010010100100 := ⟨by decide +kernel⟩
private def xpP0Pz0X00000010010100101 := xpP0Pz0X0000001001010010.child true
private theorem pP0Pz0X00000010010100101 : Done 16 0 xpP0Pz0X00000010010100101 := ⟨by decide +kernel⟩
private theorem pP0Pz0X0000001001010010 : Done 16 0 xpP0Pz0X0000001001010010 :=
  Done.join (x := xpP0Pz0X0000001001010010) (by decide +kernel) pP0Pz0X00000010010100100 pP0Pz0X00000010010100101
private def xpP0Pz0X0000001001010011 := xpP0Pz0X000000100101001.child true
private def xpP0Pz0X00000010010100110 := xpP0Pz0X0000001001010011.child false
private theorem pP0Pz0X00000010010100110 : Done 16 0 xpP0Pz0X00000010010100110 := ⟨by decide +kernel⟩
private def xpP0Pz0X00000010010100111 := xpP0Pz0X0000001001010011.child true
private theorem pP0Pz0X00000010010100111 : Done 16 0 xpP0Pz0X00000010010100111 := ⟨by decide +kernel⟩
private theorem pP0Pz0X0000001001010011 : Done 16 0 xpP0Pz0X0000001001010011 :=
  Done.join (x := xpP0Pz0X0000001001010011) (by decide +kernel) pP0Pz0X00000010010100110 pP0Pz0X00000010010100111
private theorem pP0Pz0X000000100101001 : Done 16 0 xpP0Pz0X000000100101001 :=
  Done.join (x := xpP0Pz0X000000100101001) (by decide +kernel) pP0Pz0X0000001001010010 pP0Pz0X0000001001010011
private theorem pP0Pz0X00000010010100 : Done 16 0 xpP0Pz0X00000010010100 :=
  Done.join (x := xpP0Pz0X00000010010100) (by decide +kernel) pP0Pz0X000000100101000 pP0Pz0X000000100101001
private def xpP0Pz0X00000010010101 := xpP0Pz0X0000001001010.child true
private theorem pP0Pz0X00000010010101 : Done 16 0 xpP0Pz0X00000010010101 := ⟨by decide +kernel⟩
private theorem pP0Pz0X0000001001010 : Done 16 0 xpP0Pz0X0000001001010 :=
  Done.join (x := xpP0Pz0X0000001001010) (by decide +kernel) pP0Pz0X00000010010100 pP0Pz0X00000010010101
private def xpP0Pz0X0000001001011 := xcheckJobP0PB01.child true
private theorem pP0Pz0X0000001001011 : Done 16 0 xpP0Pz0X0000001001011 := ⟨by decide +kernel⟩
private theorem pP0Pz0X000000100101 : Done 16 0 xcheckJobP0PB01 :=
  Done.join (x := xcheckJobP0PB01) (by decide +kernel) pP0Pz0X0000001001010 pP0Pz0X0000001001011
theorem checkJobP0PB0 : Done 16 0 ((((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child false) :=
  Done.join (x := ((((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child false)) (by decide +kernel) pP0Pz0X000000100100 pP0Pz0X000000100101

#print axioms FivePairs.ChartData.checkJobP0PB0

private def xcheckJobP0PB10 := ((((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child true).child false
private def xpP0Pz1X0000001001100 := xcheckJobP0PB10.child false
private def xpP0Pz1X00000010011000 := xpP0Pz1X0000001001100.child false
private def xpP0Pz1X000000100110000 := xpP0Pz1X00000010011000.child false
private theorem pP0Pz1X000000100110000 : Done 16 0 xpP0Pz1X000000100110000 := ⟨by decide +kernel⟩
private def xpP0Pz1X000000100110001 := xpP0Pz1X00000010011000.child true
private theorem pP0Pz1X000000100110001 : Done 16 0 xpP0Pz1X000000100110001 := ⟨by decide +kernel⟩
private theorem pP0Pz1X00000010011000 : Done 16 0 xpP0Pz1X00000010011000 :=
  Done.join (x := xpP0Pz1X00000010011000) (by decide +kernel) pP0Pz1X000000100110000 pP0Pz1X000000100110001
private def xpP0Pz1X00000010011001 := xpP0Pz1X0000001001100.child true
private theorem pP0Pz1X00000010011001 : Done 16 0 xpP0Pz1X00000010011001 := ⟨by decide +kernel⟩
private theorem pP0Pz1X0000001001100 : Done 16 0 xpP0Pz1X0000001001100 :=
  Done.join (x := xpP0Pz1X0000001001100) (by decide +kernel) pP0Pz1X00000010011000 pP0Pz1X00000010011001
private def xpP0Pz1X0000001001101 := xcheckJobP0PB10.child true
private theorem pP0Pz1X0000001001101 : Done 16 0 xpP0Pz1X0000001001101 := ⟨by decide +kernel⟩
private theorem pP0Pz1X000000100110 : Done 16 0 xcheckJobP0PB10 :=
  Done.join (x := xcheckJobP0PB10) (by decide +kernel) pP0Pz1X0000001001100 pP0Pz1X0000001001101
private def xcheckJobP0PB11 := ((((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child true).child true
private def xpP0Pz1X0000001001110 := xcheckJobP0PB11.child false
private def xpP0Pz1X00000010011100 := xpP0Pz1X0000001001110.child false
private def xpP0Pz1X000000100111000 := xpP0Pz1X00000010011100.child false
private theorem pP0Pz1X000000100111000 : Done 16 0 xpP0Pz1X000000100111000 := ⟨by decide +kernel⟩
private def xpP0Pz1X000000100111001 := xpP0Pz1X00000010011100.child true
private theorem pP0Pz1X000000100111001 : Done 16 0 xpP0Pz1X000000100111001 := ⟨by decide +kernel⟩
private theorem pP0Pz1X00000010011100 : Done 16 0 xpP0Pz1X00000010011100 :=
  Done.join (x := xpP0Pz1X00000010011100) (by decide +kernel) pP0Pz1X000000100111000 pP0Pz1X000000100111001
private def xpP0Pz1X00000010011101 := xpP0Pz1X0000001001110.child true
private theorem pP0Pz1X00000010011101 : Done 16 0 xpP0Pz1X00000010011101 := ⟨by decide +kernel⟩
private theorem pP0Pz1X0000001001110 : Done 16 0 xpP0Pz1X0000001001110 :=
  Done.join (x := xpP0Pz1X0000001001110) (by decide +kernel) pP0Pz1X00000010011100 pP0Pz1X00000010011101
private def xpP0Pz1X0000001001111 := xcheckJobP0PB11.child true
private def xpP0Pz1X00000010011110 := xpP0Pz1X0000001001111.child false
private def xpP0Pz1X000000100111100 := xpP0Pz1X00000010011110.child false
private theorem pP0Pz1X000000100111100 : Done 16 0 xpP0Pz1X000000100111100 := ⟨by decide +kernel⟩
private def xpP0Pz1X000000100111101 := xpP0Pz1X00000010011110.child true
private theorem pP0Pz1X000000100111101 : Done 16 0 xpP0Pz1X000000100111101 := ⟨by decide +kernel⟩
private theorem pP0Pz1X00000010011110 : Done 16 0 xpP0Pz1X00000010011110 :=
  Done.join (x := xpP0Pz1X00000010011110) (by decide +kernel) pP0Pz1X000000100111100 pP0Pz1X000000100111101
private def xpP0Pz1X00000010011111 := xpP0Pz1X0000001001111.child true
private theorem pP0Pz1X00000010011111 : Done 16 0 xpP0Pz1X00000010011111 := ⟨by decide +kernel⟩
private theorem pP0Pz1X0000001001111 : Done 16 0 xpP0Pz1X0000001001111 :=
  Done.join (x := xpP0Pz1X0000001001111) (by decide +kernel) pP0Pz1X00000010011110 pP0Pz1X00000010011111
private theorem pP0Pz1X000000100111 : Done 16 0 xcheckJobP0PB11 :=
  Done.join (x := xcheckJobP0PB11) (by decide +kernel) pP0Pz1X0000001001110 pP0Pz1X0000001001111
theorem checkJobP0PB1 : Done 16 0 ((((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child true) :=
  Done.join (x := ((((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child true)) (by decide +kernel) pP0Pz1X000000100110 pP0Pz1X000000100111

#print axioms FivePairs.ChartData.checkJobP0PB1

theorem checkJobP0PB2 : Done 16 0 ((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP0PB2

end FivePairs.ChartData
