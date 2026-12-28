module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM3NB00 := ((((Job.root (roots true) 3 false ordinary1).child false).child false).child false).child false
private def xpM3Nz0X00000 := xcheckJobM3NB00.child false
private def xpM3Nz0X000000 := xpM3Nz0X00000.child false
private def xpM3Nz0X0000000 := xpM3Nz0X000000.child false
private theorem pM3Nz0X0000000 : Done 16 3 xpM3Nz0X0000000 := ⟨by decide +kernel⟩
private def xpM3Nz0X0000001 := xpM3Nz0X000000.child true
private def xpM3Nz0X00000010 := xpM3Nz0X0000001.child false
private def xpM3Nz0X000000100 := xpM3Nz0X00000010.child false
private def xpM3Nz0X0000001000 := xpM3Nz0X000000100.child false
private theorem pM3Nz0X0000001000 : Done 16 3 xpM3Nz0X0000001000 := ⟨by decide +kernel⟩
private def xpM3Nz0X0000001001 := xpM3Nz0X000000100.child true
private theorem pM3Nz0X0000001001 : Done 16 3 xpM3Nz0X0000001001 := ⟨by decide +kernel⟩
private theorem pM3Nz0X000000100 : Done 16 3 xpM3Nz0X000000100 :=
  Done.join (x := xpM3Nz0X000000100) (by decide +kernel) pM3Nz0X0000001000 pM3Nz0X0000001001
private def xpM3Nz0X000000101 := xpM3Nz0X00000010.child true
private theorem pM3Nz0X000000101 : Done 16 3 xpM3Nz0X000000101 := ⟨by decide +kernel⟩
private theorem pM3Nz0X00000010 : Done 16 3 xpM3Nz0X00000010 :=
  Done.join (x := xpM3Nz0X00000010) (by decide +kernel) pM3Nz0X000000100 pM3Nz0X000000101
private def xpM3Nz0X00000011 := xpM3Nz0X0000001.child true
private theorem pM3Nz0X00000011 : Done 16 3 xpM3Nz0X00000011 := ⟨by decide +kernel⟩
private theorem pM3Nz0X0000001 : Done 16 3 xpM3Nz0X0000001 :=
  Done.join (x := xpM3Nz0X0000001) (by decide +kernel) pM3Nz0X00000010 pM3Nz0X00000011
private theorem pM3Nz0X000000 : Done 16 3 xpM3Nz0X000000 :=
  Done.join (x := xpM3Nz0X000000) (by decide +kernel) pM3Nz0X0000000 pM3Nz0X0000001
private def xpM3Nz0X000001 := xpM3Nz0X00000.child true
private theorem pM3Nz0X000001 : Done 16 3 xpM3Nz0X000001 := ⟨by decide +kernel⟩
private theorem pM3Nz0X00000 : Done 16 3 xpM3Nz0X00000 :=
  Done.join (x := xpM3Nz0X00000) (by decide +kernel) pM3Nz0X000000 pM3Nz0X000001
private def xpM3Nz0X00001 := xcheckJobM3NB00.child true
private def xpM3Nz0X000010 := xpM3Nz0X00001.child false
private def xpM3Nz0X0000100 := xpM3Nz0X000010.child false
private def xpM3Nz0X00001000 := xpM3Nz0X0000100.child false
private theorem pM3Nz0X00001000 : Done 16 3 xpM3Nz0X00001000 := ⟨by decide +kernel⟩
private def xpM3Nz0X00001001 := xpM3Nz0X0000100.child true
private def xpM3Nz0X000010010 := xpM3Nz0X00001001.child false
private def xpM3Nz0X0000100100 := xpM3Nz0X000010010.child false
private def xpM3Nz0X00001001000 := xpM3Nz0X0000100100.child false
private theorem pM3Nz0X00001001000 : Done 16 3 xpM3Nz0X00001001000 := ⟨by decide +kernel⟩
private def xpM3Nz0X00001001001 := xpM3Nz0X0000100100.child true
private theorem pM3Nz0X00001001001 : Done 16 3 xpM3Nz0X00001001001 := ⟨by decide +kernel⟩
private theorem pM3Nz0X0000100100 : Done 16 3 xpM3Nz0X0000100100 :=
  Done.join (x := xpM3Nz0X0000100100) (by decide +kernel) pM3Nz0X00001001000 pM3Nz0X00001001001
private def xpM3Nz0X0000100101 := xpM3Nz0X000010010.child true
private theorem pM3Nz0X0000100101 : Done 16 3 xpM3Nz0X0000100101 := ⟨by decide +kernel⟩
private theorem pM3Nz0X000010010 : Done 16 3 xpM3Nz0X000010010 :=
  Done.join (x := xpM3Nz0X000010010) (by decide +kernel) pM3Nz0X0000100100 pM3Nz0X0000100101
private def xpM3Nz0X000010011 := xpM3Nz0X00001001.child true
private theorem pM3Nz0X000010011 : Done 16 3 xpM3Nz0X000010011 := ⟨by decide +kernel⟩
private theorem pM3Nz0X00001001 : Done 16 3 xpM3Nz0X00001001 :=
  Done.join (x := xpM3Nz0X00001001) (by decide +kernel) pM3Nz0X000010010 pM3Nz0X000010011
private theorem pM3Nz0X0000100 : Done 16 3 xpM3Nz0X0000100 :=
  Done.join (x := xpM3Nz0X0000100) (by decide +kernel) pM3Nz0X00001000 pM3Nz0X00001001
private def xpM3Nz0X0000101 := xpM3Nz0X000010.child true
private def xpM3Nz0X00001010 := xpM3Nz0X0000101.child false
private theorem pM3Nz0X00001010 : Done 16 3 xpM3Nz0X00001010 := ⟨by decide +kernel⟩
private def xpM3Nz0X00001011 := xpM3Nz0X0000101.child true
private theorem pM3Nz0X00001011 : Done 16 3 xpM3Nz0X00001011 := ⟨by decide +kernel⟩
private theorem pM3Nz0X0000101 : Done 16 3 xpM3Nz0X0000101 :=
  Done.join (x := xpM3Nz0X0000101) (by decide +kernel) pM3Nz0X00001010 pM3Nz0X00001011
private theorem pM3Nz0X000010 : Done 16 3 xpM3Nz0X000010 :=
  Done.join (x := xpM3Nz0X000010) (by decide +kernel) pM3Nz0X0000100 pM3Nz0X0000101
private def xpM3Nz0X000011 := xpM3Nz0X00001.child true
private theorem pM3Nz0X000011 : Done 16 3 xpM3Nz0X000011 := ⟨by decide +kernel⟩
private theorem pM3Nz0X00001 : Done 16 3 xpM3Nz0X00001 :=
  Done.join (x := xpM3Nz0X00001) (by decide +kernel) pM3Nz0X000010 pM3Nz0X000011
private theorem pM3Nz0X0000 : Done 16 3 xcheckJobM3NB00 :=
  Done.join (x := xcheckJobM3NB00) (by decide +kernel) pM3Nz0X00000 pM3Nz0X00001
private def xcheckJobM3NB01 := ((((Job.root (roots true) 3 false ordinary1).child false).child false).child false).child true
private theorem pM3Nz0X0001 : Done 16 3 xcheckJobM3NB01 := ⟨by decide +kernel⟩
theorem checkJobM3NB0 : Done 16 3 ((((Job.root (roots true) 3 false ordinary1).child false).child false).child false) :=
  Done.join (x := ((((Job.root (roots true) 3 false ordinary1).child false).child false).child false)) (by decide +kernel) pM3Nz0X0000 pM3Nz0X0001

#print axioms FivePairs.ChartData.checkJobM3NB0

private def xcheckJobM3NB10 := ((((Job.root (roots true) 3 false ordinary1).child false).child false).child true).child false
private def xpM3Nz1X00100 := xcheckJobM3NB10.child false
private def xpM3Nz1X001000 := xpM3Nz1X00100.child false
private def xpM3Nz1X0010000 := xpM3Nz1X001000.child false
private theorem pM3Nz1X0010000 : Done 16 3 xpM3Nz1X0010000 := ⟨by decide +kernel⟩
private def xpM3Nz1X0010001 := xpM3Nz1X001000.child true
private def xpM3Nz1X00100010 := xpM3Nz1X0010001.child false
private def xpM3Nz1X001000100 := xpM3Nz1X00100010.child false
private def xpM3Nz1X0010001000 := xpM3Nz1X001000100.child false
private def xpM3Nz1X00100010000 := xpM3Nz1X0010001000.child false
private def xpM3Nz1X001000100000 := xpM3Nz1X00100010000.child false
private theorem pM3Nz1X001000100000 : Done 16 3 xpM3Nz1X001000100000 := ⟨by decide +kernel⟩
private def xpM3Nz1X001000100001 := xpM3Nz1X00100010000.child true
private theorem pM3Nz1X001000100001 : Done 16 3 xpM3Nz1X001000100001 := ⟨by decide +kernel⟩
private theorem pM3Nz1X00100010000 : Done 16 3 xpM3Nz1X00100010000 :=
  Done.join (x := xpM3Nz1X00100010000) (by decide +kernel) pM3Nz1X001000100000 pM3Nz1X001000100001
private def xpM3Nz1X00100010001 := xpM3Nz1X0010001000.child true
private theorem pM3Nz1X00100010001 : Done 16 3 xpM3Nz1X00100010001 := ⟨by decide +kernel⟩
private theorem pM3Nz1X0010001000 : Done 16 3 xpM3Nz1X0010001000 :=
  Done.join (x := xpM3Nz1X0010001000) (by decide +kernel) pM3Nz1X00100010000 pM3Nz1X00100010001
private def xpM3Nz1X0010001001 := xpM3Nz1X001000100.child true
private def xpM3Nz1X00100010010 := xpM3Nz1X0010001001.child false
private theorem pM3Nz1X00100010010 : Done 16 3 xpM3Nz1X00100010010 := ⟨by decide +kernel⟩
private def xpM3Nz1X00100010011 := xpM3Nz1X0010001001.child true
private theorem pM3Nz1X00100010011 : Done 16 3 xpM3Nz1X00100010011 := ⟨by decide +kernel⟩
private theorem pM3Nz1X0010001001 : Done 16 3 xpM3Nz1X0010001001 :=
  Done.join (x := xpM3Nz1X0010001001) (by decide +kernel) pM3Nz1X00100010010 pM3Nz1X00100010011
private theorem pM3Nz1X001000100 : Done 16 3 xpM3Nz1X001000100 :=
  Done.join (x := xpM3Nz1X001000100) (by decide +kernel) pM3Nz1X0010001000 pM3Nz1X0010001001
private def xpM3Nz1X001000101 := xpM3Nz1X00100010.child true
private theorem pM3Nz1X001000101 : Done 16 3 xpM3Nz1X001000101 := ⟨by decide +kernel⟩
private theorem pM3Nz1X00100010 : Done 16 3 xpM3Nz1X00100010 :=
  Done.join (x := xpM3Nz1X00100010) (by decide +kernel) pM3Nz1X001000100 pM3Nz1X001000101
private def xpM3Nz1X00100011 := xpM3Nz1X0010001.child true
private theorem pM3Nz1X00100011 : Done 16 3 xpM3Nz1X00100011 := ⟨by decide +kernel⟩
private theorem pM3Nz1X0010001 : Done 16 3 xpM3Nz1X0010001 :=
  Done.join (x := xpM3Nz1X0010001) (by decide +kernel) pM3Nz1X00100010 pM3Nz1X00100011
private theorem pM3Nz1X001000 : Done 16 3 xpM3Nz1X001000 :=
  Done.join (x := xpM3Nz1X001000) (by decide +kernel) pM3Nz1X0010000 pM3Nz1X0010001
private def xpM3Nz1X001001 := xpM3Nz1X00100.child true
private theorem pM3Nz1X001001 : Done 16 3 xpM3Nz1X001001 := ⟨by decide +kernel⟩
private theorem pM3Nz1X00100 : Done 16 3 xpM3Nz1X00100 :=
  Done.join (x := xpM3Nz1X00100) (by decide +kernel) pM3Nz1X001000 pM3Nz1X001001
private def xpM3Nz1X00101 := xcheckJobM3NB10.child true
private def xpM3Nz1X001010 := xpM3Nz1X00101.child false
private def xpM3Nz1X0010100 := xpM3Nz1X001010.child false
private def xpM3Nz1X00101000 := xpM3Nz1X0010100.child false
private theorem pM3Nz1X00101000 : Done 16 3 xpM3Nz1X00101000 := ⟨by decide +kernel⟩
private def xpM3Nz1X00101001 := xpM3Nz1X0010100.child true
private def xpM3Nz1X001010010 := xpM3Nz1X00101001.child false
private theorem pM3Nz1X001010010 : Done 16 3 xpM3Nz1X001010010 := ⟨by decide +kernel⟩
private def xpM3Nz1X001010011 := xpM3Nz1X00101001.child true
private theorem pM3Nz1X001010011 : Done 16 3 xpM3Nz1X001010011 := ⟨by decide +kernel⟩
private theorem pM3Nz1X00101001 : Done 16 3 xpM3Nz1X00101001 :=
  Done.join (x := xpM3Nz1X00101001) (by decide +kernel) pM3Nz1X001010010 pM3Nz1X001010011
private theorem pM3Nz1X0010100 : Done 16 3 xpM3Nz1X0010100 :=
  Done.join (x := xpM3Nz1X0010100) (by decide +kernel) pM3Nz1X00101000 pM3Nz1X00101001
private def xpM3Nz1X0010101 := xpM3Nz1X001010.child true
private def xpM3Nz1X00101010 := xpM3Nz1X0010101.child false
private theorem pM3Nz1X00101010 : Done 16 3 xpM3Nz1X00101010 := ⟨by decide +kernel⟩
private def xpM3Nz1X00101011 := xpM3Nz1X0010101.child true
private def xpM3Nz1X001010110 := xpM3Nz1X00101011.child false
private theorem pM3Nz1X001010110 : Done 16 3 xpM3Nz1X001010110 := ⟨by decide +kernel⟩
private def xpM3Nz1X001010111 := xpM3Nz1X00101011.child true
private theorem pM3Nz1X001010111 : Done 16 3 xpM3Nz1X001010111 := ⟨by decide +kernel⟩
private theorem pM3Nz1X00101011 : Done 16 3 xpM3Nz1X00101011 :=
  Done.join (x := xpM3Nz1X00101011) (by decide +kernel) pM3Nz1X001010110 pM3Nz1X001010111
private theorem pM3Nz1X0010101 : Done 16 3 xpM3Nz1X0010101 :=
  Done.join (x := xpM3Nz1X0010101) (by decide +kernel) pM3Nz1X00101010 pM3Nz1X00101011
private theorem pM3Nz1X001010 : Done 16 3 xpM3Nz1X001010 :=
  Done.join (x := xpM3Nz1X001010) (by decide +kernel) pM3Nz1X0010100 pM3Nz1X0010101
private def xpM3Nz1X001011 := xpM3Nz1X00101.child true
private theorem pM3Nz1X001011 : Done 16 3 xpM3Nz1X001011 := ⟨by decide +kernel⟩
private theorem pM3Nz1X00101 : Done 16 3 xpM3Nz1X00101 :=
  Done.join (x := xpM3Nz1X00101) (by decide +kernel) pM3Nz1X001010 pM3Nz1X001011
private theorem pM3Nz1X0010 : Done 16 3 xcheckJobM3NB10 :=
  Done.join (x := xcheckJobM3NB10) (by decide +kernel) pM3Nz1X00100 pM3Nz1X00101
private def xcheckJobM3NB11 := ((((Job.root (roots true) 3 false ordinary1).child false).child false).child true).child true
private theorem pM3Nz1X0011 : Done 16 3 xcheckJobM3NB11 := ⟨by decide +kernel⟩
theorem checkJobM3NB1 : Done 16 3 ((((Job.root (roots true) 3 false ordinary1).child false).child false).child true) :=
  Done.join (x := ((((Job.root (roots true) 3 false ordinary1).child false).child false).child true)) (by decide +kernel) pM3Nz1X0010 pM3Nz1X0011

#print axioms FivePairs.ChartData.checkJobM3NB1

end FivePairs.ChartData
