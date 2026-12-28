module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM5NB10 := ((((Job.root (roots true) 5 false ordinary1).child false).child false).child true).child false
private def xpM5Nz1X00100 := xcheckJobM5NB10.child false
private def xpM5Nz1X001000 := xpM5Nz1X00100.child false
private theorem pM5Nz1X001000 : Done 16 5 xpM5Nz1X001000 := ⟨by decide +kernel⟩
private def xpM5Nz1X001001 := xpM5Nz1X00100.child true
private def xpM5Nz1X0010010 := xpM5Nz1X001001.child false
private def xpM5Nz1X00100100 := xpM5Nz1X0010010.child false
private def xpM5Nz1X001001000 := xpM5Nz1X00100100.child false
private def xpM5Nz1X0010010000 := xpM5Nz1X001001000.child false
private theorem pM5Nz1X0010010000 : Done 16 5 xpM5Nz1X0010010000 := ⟨by decide +kernel⟩
private def xpM5Nz1X0010010001 := xpM5Nz1X001001000.child true
private theorem pM5Nz1X0010010001 : Done 16 5 xpM5Nz1X0010010001 := ⟨by decide +kernel⟩
private theorem pM5Nz1X001001000 : Done 16 5 xpM5Nz1X001001000 :=
  Done.join (x := xpM5Nz1X001001000) (by decide +kernel) pM5Nz1X0010010000 pM5Nz1X0010010001
private def xpM5Nz1X001001001 := xpM5Nz1X00100100.child true
private def xpM5Nz1X0010010010 := xpM5Nz1X001001001.child false
private def xpM5Nz1X00100100100 := xpM5Nz1X0010010010.child false
private def xpM5Nz1X001001001000 := xpM5Nz1X00100100100.child false
private theorem pM5Nz1X001001001000 : Done 16 5 xpM5Nz1X001001001000 := ⟨by decide +kernel⟩
private def xpM5Nz1X001001001001 := xpM5Nz1X00100100100.child true
private def xpM5Nz1X0010010010010 := xpM5Nz1X001001001001.child false
private theorem pM5Nz1X0010010010010 : Done 16 5 xpM5Nz1X0010010010010 := ⟨by decide +kernel⟩
private def xpM5Nz1X0010010010011 := xpM5Nz1X001001001001.child true
private theorem pM5Nz1X0010010010011 : Done 16 5 xpM5Nz1X0010010010011 := ⟨by decide +kernel⟩
private theorem pM5Nz1X001001001001 : Done 16 5 xpM5Nz1X001001001001 :=
  Done.join (x := xpM5Nz1X001001001001) (by decide +kernel) pM5Nz1X0010010010010 pM5Nz1X0010010010011
private theorem pM5Nz1X00100100100 : Done 16 5 xpM5Nz1X00100100100 :=
  Done.join (x := xpM5Nz1X00100100100) (by decide +kernel) pM5Nz1X001001001000 pM5Nz1X001001001001
private def xpM5Nz1X00100100101 := xpM5Nz1X0010010010.child true
private def xpM5Nz1X001001001010 := xpM5Nz1X00100100101.child false
private theorem pM5Nz1X001001001010 : Done 16 5 xpM5Nz1X001001001010 := ⟨by decide +kernel⟩
private def xpM5Nz1X001001001011 := xpM5Nz1X00100100101.child true
private theorem pM5Nz1X001001001011 : Done 16 5 xpM5Nz1X001001001011 := ⟨by decide +kernel⟩
private theorem pM5Nz1X00100100101 : Done 16 5 xpM5Nz1X00100100101 :=
  Done.join (x := xpM5Nz1X00100100101) (by decide +kernel) pM5Nz1X001001001010 pM5Nz1X001001001011
private theorem pM5Nz1X0010010010 : Done 16 5 xpM5Nz1X0010010010 :=
  Done.join (x := xpM5Nz1X0010010010) (by decide +kernel) pM5Nz1X00100100100 pM5Nz1X00100100101
private def xpM5Nz1X0010010011 := xpM5Nz1X001001001.child true
private theorem pM5Nz1X0010010011 : Done 16 5 xpM5Nz1X0010010011 := ⟨by decide +kernel⟩
private theorem pM5Nz1X001001001 : Done 16 5 xpM5Nz1X001001001 :=
  Done.join (x := xpM5Nz1X001001001) (by decide +kernel) pM5Nz1X0010010010 pM5Nz1X0010010011
private theorem pM5Nz1X00100100 : Done 16 5 xpM5Nz1X00100100 :=
  Done.join (x := xpM5Nz1X00100100) (by decide +kernel) pM5Nz1X001001000 pM5Nz1X001001001
private def xpM5Nz1X00100101 := xpM5Nz1X0010010.child true
private def xpM5Nz1X001001010 := xpM5Nz1X00100101.child false
private theorem pM5Nz1X001001010 : Done 16 5 xpM5Nz1X001001010 := ⟨by decide +kernel⟩
private def xpM5Nz1X001001011 := xpM5Nz1X00100101.child true
private def xpM5Nz1X0010010110 := xpM5Nz1X001001011.child false
private def xpM5Nz1X00100101100 := xpM5Nz1X0010010110.child false
private theorem pM5Nz1X00100101100 : Done 16 5 xpM5Nz1X00100101100 := ⟨by decide +kernel⟩
private def xpM5Nz1X00100101101 := xpM5Nz1X0010010110.child true
private theorem pM5Nz1X00100101101 : Done 16 5 xpM5Nz1X00100101101 := ⟨by decide +kernel⟩
private theorem pM5Nz1X0010010110 : Done 16 5 xpM5Nz1X0010010110 :=
  Done.join (x := xpM5Nz1X0010010110) (by decide +kernel) pM5Nz1X00100101100 pM5Nz1X00100101101
private def xpM5Nz1X0010010111 := xpM5Nz1X001001011.child true
private theorem pM5Nz1X0010010111 : Done 16 5 xpM5Nz1X0010010111 := ⟨by decide +kernel⟩
private theorem pM5Nz1X001001011 : Done 16 5 xpM5Nz1X001001011 :=
  Done.join (x := xpM5Nz1X001001011) (by decide +kernel) pM5Nz1X0010010110 pM5Nz1X0010010111
private theorem pM5Nz1X00100101 : Done 16 5 xpM5Nz1X00100101 :=
  Done.join (x := xpM5Nz1X00100101) (by decide +kernel) pM5Nz1X001001010 pM5Nz1X001001011
private theorem pM5Nz1X0010010 : Done 16 5 xpM5Nz1X0010010 :=
  Done.join (x := xpM5Nz1X0010010) (by decide +kernel) pM5Nz1X00100100 pM5Nz1X00100101
private def xpM5Nz1X0010011 := xpM5Nz1X001001.child true
private theorem pM5Nz1X0010011 : Done 16 5 xpM5Nz1X0010011 := ⟨by decide +kernel⟩
private theorem pM5Nz1X001001 : Done 16 5 xpM5Nz1X001001 :=
  Done.join (x := xpM5Nz1X001001) (by decide +kernel) pM5Nz1X0010010 pM5Nz1X0010011
private theorem pM5Nz1X00100 : Done 16 5 xpM5Nz1X00100 :=
  Done.join (x := xpM5Nz1X00100) (by decide +kernel) pM5Nz1X001000 pM5Nz1X001001
private def xpM5Nz1X00101 := xcheckJobM5NB10.child true
private theorem pM5Nz1X00101 : Done 16 5 xpM5Nz1X00101 := ⟨by decide +kernel⟩
private theorem pM5Nz1X0010 : Done 16 5 xcheckJobM5NB10 :=
  Done.join (x := xcheckJobM5NB10) (by decide +kernel) pM5Nz1X00100 pM5Nz1X00101
private def xcheckJobM5NB11 := ((((Job.root (roots true) 5 false ordinary1).child false).child false).child true).child true
private theorem pM5Nz1X0011 : Done 16 5 xcheckJobM5NB11 := ⟨by decide +kernel⟩
theorem checkJobM5NB1 : Done 16 5 ((((Job.root (roots true) 5 false ordinary1).child false).child false).child true) :=
  Done.join (x := ((((Job.root (roots true) 5 false ordinary1).child false).child false).child true)) (by decide +kernel) pM5Nz1X0010 pM5Nz1X0011

#print axioms FivePairs.ChartData.checkJobM5NB1

private def xcheckJobM5NB20 := (((Job.root (roots true) 5 false ordinary1).child false).child true).child false
private theorem pM5Nz2X010 : Done 16 5 xcheckJobM5NB20 := ⟨by decide +kernel⟩
private def xcheckJobM5NB21 := (((Job.root (roots true) 5 false ordinary1).child false).child true).child true
private def xpM5Nz2X0110 := xcheckJobM5NB21.child false
private def xpM5Nz2X01100 := xpM5Nz2X0110.child false
private def xpM5Nz2X011000 := xpM5Nz2X01100.child false
private def xpM5Nz2X0110000 := xpM5Nz2X011000.child false
private def xpM5Nz2X01100000 := xpM5Nz2X0110000.child false
private def xpM5Nz2X011000000 := xpM5Nz2X01100000.child false
private def xpM5Nz2X0110000000 := xpM5Nz2X011000000.child false
private def xpM5Nz2X01100000000 := xpM5Nz2X0110000000.child false
private def xpM5Nz2X011000000000 := xpM5Nz2X01100000000.child false
private theorem pM5Nz2X011000000000 : Done 16 5 xpM5Nz2X011000000000 := ⟨by decide +kernel⟩
private def xpM5Nz2X011000000001 := xpM5Nz2X01100000000.child true
private def xpM5Nz2X0110000000010 := xpM5Nz2X011000000001.child false
private def xpM5Nz2X01100000000100 := xpM5Nz2X0110000000010.child false
private def xpM5Nz2X011000000001000 := xpM5Nz2X01100000000100.child false
private theorem pM5Nz2X011000000001000 : Done 16 5 xpM5Nz2X011000000001000 := ⟨by decide +kernel⟩
private def xpM5Nz2X011000000001001 := xpM5Nz2X01100000000100.child true
private theorem pM5Nz2X011000000001001 : Done 16 5 xpM5Nz2X011000000001001 := ⟨by decide +kernel⟩
private theorem pM5Nz2X01100000000100 : Done 16 5 xpM5Nz2X01100000000100 :=
  Done.join (x := xpM5Nz2X01100000000100) (by decide +kernel) pM5Nz2X011000000001000 pM5Nz2X011000000001001
private def xpM5Nz2X01100000000101 := xpM5Nz2X0110000000010.child true
private theorem pM5Nz2X01100000000101 : Done 16 5 xpM5Nz2X01100000000101 := ⟨by decide +kernel⟩
private theorem pM5Nz2X0110000000010 : Done 16 5 xpM5Nz2X0110000000010 :=
  Done.join (x := xpM5Nz2X0110000000010) (by decide +kernel) pM5Nz2X01100000000100 pM5Nz2X01100000000101
private def xpM5Nz2X0110000000011 := xpM5Nz2X011000000001.child true
private theorem pM5Nz2X0110000000011 : Done 16 5 xpM5Nz2X0110000000011 := ⟨by decide +kernel⟩
private theorem pM5Nz2X011000000001 : Done 16 5 xpM5Nz2X011000000001 :=
  Done.join (x := xpM5Nz2X011000000001) (by decide +kernel) pM5Nz2X0110000000010 pM5Nz2X0110000000011
private theorem pM5Nz2X01100000000 : Done 16 5 xpM5Nz2X01100000000 :=
  Done.join (x := xpM5Nz2X01100000000) (by decide +kernel) pM5Nz2X011000000000 pM5Nz2X011000000001
private def xpM5Nz2X01100000001 := xpM5Nz2X0110000000.child true
private theorem pM5Nz2X01100000001 : Done 16 5 xpM5Nz2X01100000001 := ⟨by decide +kernel⟩
private theorem pM5Nz2X0110000000 : Done 16 5 xpM5Nz2X0110000000 :=
  Done.join (x := xpM5Nz2X0110000000) (by decide +kernel) pM5Nz2X01100000000 pM5Nz2X01100000001
private def xpM5Nz2X0110000001 := xpM5Nz2X011000000.child true
private theorem pM5Nz2X0110000001 : Done 16 5 xpM5Nz2X0110000001 := ⟨by decide +kernel⟩
private theorem pM5Nz2X011000000 : Done 16 5 xpM5Nz2X011000000 :=
  Done.join (x := xpM5Nz2X011000000) (by decide +kernel) pM5Nz2X0110000000 pM5Nz2X0110000001
private def xpM5Nz2X011000001 := xpM5Nz2X01100000.child true
private theorem pM5Nz2X011000001 : Done 16 5 xpM5Nz2X011000001 := ⟨by decide +kernel⟩
private theorem pM5Nz2X01100000 : Done 16 5 xpM5Nz2X01100000 :=
  Done.join (x := xpM5Nz2X01100000) (by decide +kernel) pM5Nz2X011000000 pM5Nz2X011000001
private def xpM5Nz2X01100001 := xpM5Nz2X0110000.child true
private theorem pM5Nz2X01100001 : Done 16 5 xpM5Nz2X01100001 := ⟨by decide +kernel⟩
private theorem pM5Nz2X0110000 : Done 16 5 xpM5Nz2X0110000 :=
  Done.join (x := xpM5Nz2X0110000) (by decide +kernel) pM5Nz2X01100000 pM5Nz2X01100001
private def xpM5Nz2X0110001 := xpM5Nz2X011000.child true
private theorem pM5Nz2X0110001 : Done 16 5 xpM5Nz2X0110001 := ⟨by decide +kernel⟩
private theorem pM5Nz2X011000 : Done 16 5 xpM5Nz2X011000 :=
  Done.join (x := xpM5Nz2X011000) (by decide +kernel) pM5Nz2X0110000 pM5Nz2X0110001
private def xpM5Nz2X011001 := xpM5Nz2X01100.child true
private theorem pM5Nz2X011001 : Done 16 5 xpM5Nz2X011001 := ⟨by decide +kernel⟩
private theorem pM5Nz2X01100 : Done 16 5 xpM5Nz2X01100 :=
  Done.join (x := xpM5Nz2X01100) (by decide +kernel) pM5Nz2X011000 pM5Nz2X011001
private def xpM5Nz2X01101 := xpM5Nz2X0110.child true
private def xpM5Nz2X011010 := xpM5Nz2X01101.child false
private theorem pM5Nz2X011010 : Done 16 5 xpM5Nz2X011010 := ⟨by decide +kernel⟩
private def xpM5Nz2X011011 := xpM5Nz2X01101.child true
private theorem pM5Nz2X011011 : Done 16 5 xpM5Nz2X011011 := ⟨by decide +kernel⟩
private theorem pM5Nz2X01101 : Done 16 5 xpM5Nz2X01101 :=
  Done.join (x := xpM5Nz2X01101) (by decide +kernel) pM5Nz2X011010 pM5Nz2X011011
private theorem pM5Nz2X0110 : Done 16 5 xpM5Nz2X0110 :=
  Done.join (x := xpM5Nz2X0110) (by decide +kernel) pM5Nz2X01100 pM5Nz2X01101
private def xpM5Nz2X0111 := xcheckJobM5NB21.child true
private theorem pM5Nz2X0111 : Done 16 5 xpM5Nz2X0111 := ⟨by decide +kernel⟩
private theorem pM5Nz2X011 : Done 16 5 xcheckJobM5NB21 :=
  Done.join (x := xcheckJobM5NB21) (by decide +kernel) pM5Nz2X0110 pM5Nz2X0111
theorem checkJobM5NB2 : Done 16 5 (((Job.root (roots true) 5 false ordinary1).child false).child true) :=
  Done.join (x := (((Job.root (roots true) 5 false ordinary1).child false).child true)) (by decide +kernel) pM5Nz2X010 pM5Nz2X011

#print axioms FivePairs.ChartData.checkJobM5NB2

theorem checkJobM5NB3 : Done 16 5 (((Job.root (roots true) 5 false ordinary1).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM5NB3

end FivePairs.ChartData
