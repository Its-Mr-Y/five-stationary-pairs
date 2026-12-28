module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM1NB100 := (((((((Job.root (roots true) 1 false ordinary1).child false).child false).child true).child false).child true).child false).child false
private def xpM1Nz10X00101000 := xcheckJobM1NB100.child false
private def xpM1Nz10X001010000 := xpM1Nz10X00101000.child false
private theorem pM1Nz10X001010000 : Done 16 1 xpM1Nz10X001010000 := ⟨by decide +kernel⟩
private def xpM1Nz10X001010001 := xpM1Nz10X00101000.child true
private theorem pM1Nz10X001010001 : Done 16 1 xpM1Nz10X001010001 := ⟨by decide +kernel⟩
private theorem pM1Nz10X00101000 : Done 16 1 xpM1Nz10X00101000 :=
  Done.join (x := xpM1Nz10X00101000) (by decide +kernel) pM1Nz10X001010000 pM1Nz10X001010001
private def xpM1Nz10X00101001 := xcheckJobM1NB100.child true
private def xpM1Nz10X001010010 := xpM1Nz10X00101001.child false
private def xpM1Nz10X0010100100 := xpM1Nz10X001010010.child false
private theorem pM1Nz10X0010100100 : Done 16 1 xpM1Nz10X0010100100 := ⟨by decide +kernel⟩
private def xpM1Nz10X0010100101 := xpM1Nz10X001010010.child true
private theorem pM1Nz10X0010100101 : Done 16 1 xpM1Nz10X0010100101 := ⟨by decide +kernel⟩
private theorem pM1Nz10X001010010 : Done 16 1 xpM1Nz10X001010010 :=
  Done.join (x := xpM1Nz10X001010010) (by decide +kernel) pM1Nz10X0010100100 pM1Nz10X0010100101
private def xpM1Nz10X001010011 := xpM1Nz10X00101001.child true
private theorem pM1Nz10X001010011 : Done 16 1 xpM1Nz10X001010011 := ⟨by decide +kernel⟩
private theorem pM1Nz10X00101001 : Done 16 1 xpM1Nz10X00101001 :=
  Done.join (x := xpM1Nz10X00101001) (by decide +kernel) pM1Nz10X001010010 pM1Nz10X001010011
private theorem pM1Nz10X0010100 : Done 16 1 xcheckJobM1NB100 :=
  Done.join (x := xcheckJobM1NB100) (by decide +kernel) pM1Nz10X00101000 pM1Nz10X00101001
private def xcheckJobM1NB101 := (((((((Job.root (roots true) 1 false ordinary1).child false).child false).child true).child false).child true).child false).child true
private def xpM1Nz10X00101010 := xcheckJobM1NB101.child false
private theorem pM1Nz10X00101010 : Done 16 1 xpM1Nz10X00101010 := ⟨by decide +kernel⟩
private def xpM1Nz10X00101011 := xcheckJobM1NB101.child true
private theorem pM1Nz10X00101011 : Done 16 1 xpM1Nz10X00101011 := ⟨by decide +kernel⟩
private theorem pM1Nz10X0010101 : Done 16 1 xcheckJobM1NB101 :=
  Done.join (x := xcheckJobM1NB101) (by decide +kernel) pM1Nz10X00101010 pM1Nz10X00101011
theorem checkJobM1NB10 : Done 16 1 (((((((Job.root (roots true) 1 false ordinary1).child false).child false).child true).child false).child true).child false) :=
  Done.join (x := (((((((Job.root (roots true) 1 false ordinary1).child false).child false).child true).child false).child true).child false)) (by decide +kernel) pM1Nz10X0010100 pM1Nz10X0010101

#print axioms FivePairs.ChartData.checkJobM1NB10

private def xcheckJobM1NB110 := (((((((Job.root (roots true) 1 false ordinary1).child false).child false).child true).child false).child true).child true).child false
private def xpM1Nz11X00101100 := xcheckJobM1NB110.child false
private def xpM1Nz11X001011000 := xpM1Nz11X00101100.child false
private theorem pM1Nz11X001011000 : Done 16 1 xpM1Nz11X001011000 := ⟨by decide +kernel⟩
private def xpM1Nz11X001011001 := xpM1Nz11X00101100.child true
private theorem pM1Nz11X001011001 : Done 16 1 xpM1Nz11X001011001 := ⟨by decide +kernel⟩
private theorem pM1Nz11X00101100 : Done 16 1 xpM1Nz11X00101100 :=
  Done.join (x := xpM1Nz11X00101100) (by decide +kernel) pM1Nz11X001011000 pM1Nz11X001011001
private def xpM1Nz11X00101101 := xcheckJobM1NB110.child true
private theorem pM1Nz11X00101101 : Done 16 1 xpM1Nz11X00101101 := ⟨by decide +kernel⟩
private theorem pM1Nz11X0010110 : Done 16 1 xcheckJobM1NB110 :=
  Done.join (x := xcheckJobM1NB110) (by decide +kernel) pM1Nz11X00101100 pM1Nz11X00101101
private def xcheckJobM1NB111 := (((((((Job.root (roots true) 1 false ordinary1).child false).child false).child true).child false).child true).child true).child true
private def xpM1Nz11X00101110 := xcheckJobM1NB111.child false
private def xpM1Nz11X001011100 := xpM1Nz11X00101110.child false
private def xpM1Nz11X0010111000 := xpM1Nz11X001011100.child false
private theorem pM1Nz11X0010111000 : Done 16 1 xpM1Nz11X0010111000 := ⟨by decide +kernel⟩
private def xpM1Nz11X0010111001 := xpM1Nz11X001011100.child true
private theorem pM1Nz11X0010111001 : Done 16 1 xpM1Nz11X0010111001 := ⟨by decide +kernel⟩
private theorem pM1Nz11X001011100 : Done 16 1 xpM1Nz11X001011100 :=
  Done.join (x := xpM1Nz11X001011100) (by decide +kernel) pM1Nz11X0010111000 pM1Nz11X0010111001
private def xpM1Nz11X001011101 := xpM1Nz11X00101110.child true
private def xpM1Nz11X0010111010 := xpM1Nz11X001011101.child false
private theorem pM1Nz11X0010111010 : Done 16 1 xpM1Nz11X0010111010 := ⟨by decide +kernel⟩
private def xpM1Nz11X0010111011 := xpM1Nz11X001011101.child true
private theorem pM1Nz11X0010111011 : Done 16 1 xpM1Nz11X0010111011 := ⟨by decide +kernel⟩
private theorem pM1Nz11X001011101 : Done 16 1 xpM1Nz11X001011101 :=
  Done.join (x := xpM1Nz11X001011101) (by decide +kernel) pM1Nz11X0010111010 pM1Nz11X0010111011
private theorem pM1Nz11X00101110 : Done 16 1 xpM1Nz11X00101110 :=
  Done.join (x := xpM1Nz11X00101110) (by decide +kernel) pM1Nz11X001011100 pM1Nz11X001011101
private def xpM1Nz11X00101111 := xcheckJobM1NB111.child true
private theorem pM1Nz11X00101111 : Done 16 1 xpM1Nz11X00101111 := ⟨by decide +kernel⟩
private theorem pM1Nz11X0010111 : Done 16 1 xcheckJobM1NB111 :=
  Done.join (x := xcheckJobM1NB111) (by decide +kernel) pM1Nz11X00101110 pM1Nz11X00101111
theorem checkJobM1NB11 : Done 16 1 (((((((Job.root (roots true) 1 false ordinary1).child false).child false).child true).child false).child true).child true) :=
  Done.join (x := (((((((Job.root (roots true) 1 false ordinary1).child false).child false).child true).child false).child true).child true)) (by decide +kernel) pM1Nz11X0010110 pM1Nz11X0010111

#print axioms FivePairs.ChartData.checkJobM1NB11

private def xcheckJobM1NB120 := (((((Job.root (roots true) 1 false ordinary1).child false).child true).child false).child false).child false
private theorem pM1Nz12X01000 : Done 16 1 xcheckJobM1NB120 := ⟨by decide +kernel⟩
private def xcheckJobM1NB121 := (((((Job.root (roots true) 1 false ordinary1).child false).child true).child false).child false).child true
private theorem pM1Nz12X01001 : Done 16 1 xcheckJobM1NB121 := ⟨by decide +kernel⟩
theorem checkJobM1NB12 : Done 16 1 (((((Job.root (roots true) 1 false ordinary1).child false).child true).child false).child false) :=
  Done.join (x := (((((Job.root (roots true) 1 false ordinary1).child false).child true).child false).child false)) (by decide +kernel) pM1Nz12X01000 pM1Nz12X01001

#print axioms FivePairs.ChartData.checkJobM1NB12

end FivePairs.ChartData
