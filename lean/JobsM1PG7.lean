module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM1PB100 := (((((((Job.root (roots true) 1 true ordinary1).child false).child false).child true).child false).child true).child false).child false
private def xpM1Pz10X00101000 := xcheckJobM1PB100.child false
private def xpM1Pz10X001010000 := xpM1Pz10X00101000.child false
private theorem pM1Pz10X001010000 : Done 16 1 xpM1Pz10X001010000 := ⟨by decide +kernel⟩
private def xpM1Pz10X001010001 := xpM1Pz10X00101000.child true
private theorem pM1Pz10X001010001 : Done 16 1 xpM1Pz10X001010001 := ⟨by decide +kernel⟩
private theorem pM1Pz10X00101000 : Done 16 1 xpM1Pz10X00101000 :=
  Done.join (x := xpM1Pz10X00101000) (by decide +kernel) pM1Pz10X001010000 pM1Pz10X001010001
private def xpM1Pz10X00101001 := xcheckJobM1PB100.child true
private def xpM1Pz10X001010010 := xpM1Pz10X00101001.child false
private def xpM1Pz10X0010100100 := xpM1Pz10X001010010.child false
private theorem pM1Pz10X0010100100 : Done 16 1 xpM1Pz10X0010100100 := ⟨by decide +kernel⟩
private def xpM1Pz10X0010100101 := xpM1Pz10X001010010.child true
private theorem pM1Pz10X0010100101 : Done 16 1 xpM1Pz10X0010100101 := ⟨by decide +kernel⟩
private theorem pM1Pz10X001010010 : Done 16 1 xpM1Pz10X001010010 :=
  Done.join (x := xpM1Pz10X001010010) (by decide +kernel) pM1Pz10X0010100100 pM1Pz10X0010100101
private def xpM1Pz10X001010011 := xpM1Pz10X00101001.child true
private theorem pM1Pz10X001010011 : Done 16 1 xpM1Pz10X001010011 := ⟨by decide +kernel⟩
private theorem pM1Pz10X00101001 : Done 16 1 xpM1Pz10X00101001 :=
  Done.join (x := xpM1Pz10X00101001) (by decide +kernel) pM1Pz10X001010010 pM1Pz10X001010011
private theorem pM1Pz10X0010100 : Done 16 1 xcheckJobM1PB100 :=
  Done.join (x := xcheckJobM1PB100) (by decide +kernel) pM1Pz10X00101000 pM1Pz10X00101001
private def xcheckJobM1PB101 := (((((((Job.root (roots true) 1 true ordinary1).child false).child false).child true).child false).child true).child false).child true
private def xpM1Pz10X00101010 := xcheckJobM1PB101.child false
private theorem pM1Pz10X00101010 : Done 16 1 xpM1Pz10X00101010 := ⟨by decide +kernel⟩
private def xpM1Pz10X00101011 := xcheckJobM1PB101.child true
private theorem pM1Pz10X00101011 : Done 16 1 xpM1Pz10X00101011 := ⟨by decide +kernel⟩
private theorem pM1Pz10X0010101 : Done 16 1 xcheckJobM1PB101 :=
  Done.join (x := xcheckJobM1PB101) (by decide +kernel) pM1Pz10X00101010 pM1Pz10X00101011
theorem checkJobM1PB10 : Done 16 1 (((((((Job.root (roots true) 1 true ordinary1).child false).child false).child true).child false).child true).child false) :=
  Done.join (x := (((((((Job.root (roots true) 1 true ordinary1).child false).child false).child true).child false).child true).child false)) (by decide +kernel) pM1Pz10X0010100 pM1Pz10X0010101

#print axioms FivePairs.ChartData.checkJobM1PB10

private def xcheckJobM1PB110 := (((((((Job.root (roots true) 1 true ordinary1).child false).child false).child true).child false).child true).child true).child false
private def xpM1Pz11X00101100 := xcheckJobM1PB110.child false
private def xpM1Pz11X001011000 := xpM1Pz11X00101100.child false
private theorem pM1Pz11X001011000 : Done 16 1 xpM1Pz11X001011000 := ⟨by decide +kernel⟩
private def xpM1Pz11X001011001 := xpM1Pz11X00101100.child true
private theorem pM1Pz11X001011001 : Done 16 1 xpM1Pz11X001011001 := ⟨by decide +kernel⟩
private theorem pM1Pz11X00101100 : Done 16 1 xpM1Pz11X00101100 :=
  Done.join (x := xpM1Pz11X00101100) (by decide +kernel) pM1Pz11X001011000 pM1Pz11X001011001
private def xpM1Pz11X00101101 := xcheckJobM1PB110.child true
private theorem pM1Pz11X00101101 : Done 16 1 xpM1Pz11X00101101 := ⟨by decide +kernel⟩
private theorem pM1Pz11X0010110 : Done 16 1 xcheckJobM1PB110 :=
  Done.join (x := xcheckJobM1PB110) (by decide +kernel) pM1Pz11X00101100 pM1Pz11X00101101
private def xcheckJobM1PB111 := (((((((Job.root (roots true) 1 true ordinary1).child false).child false).child true).child false).child true).child true).child true
private def xpM1Pz11X00101110 := xcheckJobM1PB111.child false
private def xpM1Pz11X001011100 := xpM1Pz11X00101110.child false
private def xpM1Pz11X0010111000 := xpM1Pz11X001011100.child false
private theorem pM1Pz11X0010111000 : Done 16 1 xpM1Pz11X0010111000 := ⟨by decide +kernel⟩
private def xpM1Pz11X0010111001 := xpM1Pz11X001011100.child true
private theorem pM1Pz11X0010111001 : Done 16 1 xpM1Pz11X0010111001 := ⟨by decide +kernel⟩
private theorem pM1Pz11X001011100 : Done 16 1 xpM1Pz11X001011100 :=
  Done.join (x := xpM1Pz11X001011100) (by decide +kernel) pM1Pz11X0010111000 pM1Pz11X0010111001
private def xpM1Pz11X001011101 := xpM1Pz11X00101110.child true
private def xpM1Pz11X0010111010 := xpM1Pz11X001011101.child false
private theorem pM1Pz11X0010111010 : Done 16 1 xpM1Pz11X0010111010 := ⟨by decide +kernel⟩
private def xpM1Pz11X0010111011 := xpM1Pz11X001011101.child true
private theorem pM1Pz11X0010111011 : Done 16 1 xpM1Pz11X0010111011 := ⟨by decide +kernel⟩
private theorem pM1Pz11X001011101 : Done 16 1 xpM1Pz11X001011101 :=
  Done.join (x := xpM1Pz11X001011101) (by decide +kernel) pM1Pz11X0010111010 pM1Pz11X0010111011
private theorem pM1Pz11X00101110 : Done 16 1 xpM1Pz11X00101110 :=
  Done.join (x := xpM1Pz11X00101110) (by decide +kernel) pM1Pz11X001011100 pM1Pz11X001011101
private def xpM1Pz11X00101111 := xcheckJobM1PB111.child true
private theorem pM1Pz11X00101111 : Done 16 1 xpM1Pz11X00101111 := ⟨by decide +kernel⟩
private theorem pM1Pz11X0010111 : Done 16 1 xcheckJobM1PB111 :=
  Done.join (x := xcheckJobM1PB111) (by decide +kernel) pM1Pz11X00101110 pM1Pz11X00101111
theorem checkJobM1PB11 : Done 16 1 (((((((Job.root (roots true) 1 true ordinary1).child false).child false).child true).child false).child true).child true) :=
  Done.join (x := (((((((Job.root (roots true) 1 true ordinary1).child false).child false).child true).child false).child true).child true)) (by decide +kernel) pM1Pz11X0010110 pM1Pz11X0010111

#print axioms FivePairs.ChartData.checkJobM1PB11

theorem checkJobM1PB12 : Done 16 1 (((((Job.root (roots true) 1 true ordinary1).child false).child true).child false).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM1PB12

end FivePairs.ChartData
