module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP2NB190 := ((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child true).child false
private def xpP2Nz19X0010100 := xcheckJobP2NB190.child false
private def xpP2Nz19X00101000 := xpP2Nz19X0010100.child false
private theorem pP2Nz19X00101000 : Done 16 2 xpP2Nz19X00101000 := ⟨by decide +kernel⟩
private def xpP2Nz19X00101001 := xpP2Nz19X0010100.child true
private def xpP2Nz19X001010010 := xpP2Nz19X00101001.child false
private def xpP2Nz19X0010100100 := xpP2Nz19X001010010.child false
private theorem pP2Nz19X0010100100 : Done 16 2 xpP2Nz19X0010100100 := ⟨by decide +kernel⟩
private def xpP2Nz19X0010100101 := xpP2Nz19X001010010.child true
private theorem pP2Nz19X0010100101 : Done 16 2 xpP2Nz19X0010100101 := ⟨by decide +kernel⟩
private theorem pP2Nz19X001010010 : Done 16 2 xpP2Nz19X001010010 :=
  Done.join (x := xpP2Nz19X001010010) (by decide +kernel) pP2Nz19X0010100100 pP2Nz19X0010100101
private def xpP2Nz19X001010011 := xpP2Nz19X00101001.child true
private theorem pP2Nz19X001010011 : Done 16 2 xpP2Nz19X001010011 := ⟨by decide +kernel⟩
private theorem pP2Nz19X00101001 : Done 16 2 xpP2Nz19X00101001 :=
  Done.join (x := xpP2Nz19X00101001) (by decide +kernel) pP2Nz19X001010010 pP2Nz19X001010011
private theorem pP2Nz19X0010100 : Done 16 2 xpP2Nz19X0010100 :=
  Done.join (x := xpP2Nz19X0010100) (by decide +kernel) pP2Nz19X00101000 pP2Nz19X00101001
private def xpP2Nz19X0010101 := xcheckJobP2NB190.child true
private def xpP2Nz19X00101010 := xpP2Nz19X0010101.child false
private theorem pP2Nz19X00101010 : Done 16 2 xpP2Nz19X00101010 := ⟨by decide +kernel⟩
private def xpP2Nz19X00101011 := xpP2Nz19X0010101.child true
private def xpP2Nz19X001010110 := xpP2Nz19X00101011.child false
private def xpP2Nz19X0010101100 := xpP2Nz19X001010110.child false
private theorem pP2Nz19X0010101100 : Done 16 2 xpP2Nz19X0010101100 := ⟨by decide +kernel⟩
private def xpP2Nz19X0010101101 := xpP2Nz19X001010110.child true
private theorem pP2Nz19X0010101101 : Done 16 2 xpP2Nz19X0010101101 := ⟨by decide +kernel⟩
private theorem pP2Nz19X001010110 : Done 16 2 xpP2Nz19X001010110 :=
  Done.join (x := xpP2Nz19X001010110) (by decide +kernel) pP2Nz19X0010101100 pP2Nz19X0010101101
private def xpP2Nz19X001010111 := xpP2Nz19X00101011.child true
private theorem pP2Nz19X001010111 : Done 16 2 xpP2Nz19X001010111 := ⟨by decide +kernel⟩
private theorem pP2Nz19X00101011 : Done 16 2 xpP2Nz19X00101011 :=
  Done.join (x := xpP2Nz19X00101011) (by decide +kernel) pP2Nz19X001010110 pP2Nz19X001010111
private theorem pP2Nz19X0010101 : Done 16 2 xpP2Nz19X0010101 :=
  Done.join (x := xpP2Nz19X0010101) (by decide +kernel) pP2Nz19X00101010 pP2Nz19X00101011
private theorem pP2Nz19X001010 : Done 16 2 xcheckJobP2NB190 :=
  Done.join (x := xcheckJobP2NB190) (by decide +kernel) pP2Nz19X0010100 pP2Nz19X0010101
private def xcheckJobP2NB191 := ((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child true).child true
private def xpP2Nz19X0010110 := xcheckJobP2NB191.child false
private theorem pP2Nz19X0010110 : Done 16 2 xpP2Nz19X0010110 := ⟨by decide +kernel⟩
private def xpP2Nz19X0010111 := xcheckJobP2NB191.child true
private def xpP2Nz19X00101110 := xpP2Nz19X0010111.child false
private def xpP2Nz19X001011100 := xpP2Nz19X00101110.child false
private theorem pP2Nz19X001011100 : Done 16 2 xpP2Nz19X001011100 := ⟨by decide +kernel⟩
private def xpP2Nz19X001011101 := xpP2Nz19X00101110.child true
private theorem pP2Nz19X001011101 : Done 16 2 xpP2Nz19X001011101 := ⟨by decide +kernel⟩
private theorem pP2Nz19X00101110 : Done 16 2 xpP2Nz19X00101110 :=
  Done.join (x := xpP2Nz19X00101110) (by decide +kernel) pP2Nz19X001011100 pP2Nz19X001011101
private def xpP2Nz19X00101111 := xpP2Nz19X0010111.child true
private theorem pP2Nz19X00101111 : Done 16 2 xpP2Nz19X00101111 := ⟨by decide +kernel⟩
private theorem pP2Nz19X0010111 : Done 16 2 xpP2Nz19X0010111 :=
  Done.join (x := xpP2Nz19X0010111) (by decide +kernel) pP2Nz19X00101110 pP2Nz19X00101111
private theorem pP2Nz19X001011 : Done 16 2 xcheckJobP2NB191 :=
  Done.join (x := xcheckJobP2NB191) (by decide +kernel) pP2Nz19X0010110 pP2Nz19X0010111
theorem checkJobP2NB19 : Done 16 2 ((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child true) :=
  Done.join (x := ((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child true)) (by decide +kernel) pP2Nz19X001010 pP2Nz19X001011

#print axioms FivePairs.ChartData.checkJobP2NB19

theorem checkJobP2NB20 : Done 16 2 (((((Job.root (roots false) 2 false ordinary0).child false).child true).child false).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP2NB20

private def xcheckJobP2NB210 := (((((((Job.root (roots false) 2 false ordinary0).child false).child true).child false).child true).child false).child false).child false
private def xpP2Nz21X01010000 := xcheckJobP2NB210.child false
private def xpP2Nz21X010100000 := xpP2Nz21X01010000.child false
private def xpP2Nz21X0101000000 := xpP2Nz21X010100000.child false
private theorem pP2Nz21X0101000000 : Done 16 2 xpP2Nz21X0101000000 := ⟨by decide +kernel⟩
private def xpP2Nz21X0101000001 := xpP2Nz21X010100000.child true
private theorem pP2Nz21X0101000001 : Done 16 2 xpP2Nz21X0101000001 := ⟨by decide +kernel⟩
private theorem pP2Nz21X010100000 : Done 16 2 xpP2Nz21X010100000 :=
  Done.join (x := xpP2Nz21X010100000) (by decide +kernel) pP2Nz21X0101000000 pP2Nz21X0101000001
private def xpP2Nz21X010100001 := xpP2Nz21X01010000.child true
private def xpP2Nz21X0101000010 := xpP2Nz21X010100001.child false
private theorem pP2Nz21X0101000010 : Done 16 2 xpP2Nz21X0101000010 := ⟨by decide +kernel⟩
private def xpP2Nz21X0101000011 := xpP2Nz21X010100001.child true
private theorem pP2Nz21X0101000011 : Done 16 2 xpP2Nz21X0101000011 := ⟨by decide +kernel⟩
private theorem pP2Nz21X010100001 : Done 16 2 xpP2Nz21X010100001 :=
  Done.join (x := xpP2Nz21X010100001) (by decide +kernel) pP2Nz21X0101000010 pP2Nz21X0101000011
private theorem pP2Nz21X01010000 : Done 16 2 xpP2Nz21X01010000 :=
  Done.join (x := xpP2Nz21X01010000) (by decide +kernel) pP2Nz21X010100000 pP2Nz21X010100001
private def xpP2Nz21X01010001 := xcheckJobP2NB210.child true
private def xpP2Nz21X010100010 := xpP2Nz21X01010001.child false
private theorem pP2Nz21X010100010 : Done 16 2 xpP2Nz21X010100010 := ⟨by decide +kernel⟩
private def xpP2Nz21X010100011 := xpP2Nz21X01010001.child true
private def xpP2Nz21X0101000110 := xpP2Nz21X010100011.child false
private def xpP2Nz21X01010001100 := xpP2Nz21X0101000110.child false
private theorem pP2Nz21X01010001100 : Done 16 2 xpP2Nz21X01010001100 := ⟨by decide +kernel⟩
private def xpP2Nz21X01010001101 := xpP2Nz21X0101000110.child true
private theorem pP2Nz21X01010001101 : Done 16 2 xpP2Nz21X01010001101 := ⟨by decide +kernel⟩
private theorem pP2Nz21X0101000110 : Done 16 2 xpP2Nz21X0101000110 :=
  Done.join (x := xpP2Nz21X0101000110) (by decide +kernel) pP2Nz21X01010001100 pP2Nz21X01010001101
private def xpP2Nz21X0101000111 := xpP2Nz21X010100011.child true
private theorem pP2Nz21X0101000111 : Done 16 2 xpP2Nz21X0101000111 := ⟨by decide +kernel⟩
private theorem pP2Nz21X010100011 : Done 16 2 xpP2Nz21X010100011 :=
  Done.join (x := xpP2Nz21X010100011) (by decide +kernel) pP2Nz21X0101000110 pP2Nz21X0101000111
private theorem pP2Nz21X01010001 : Done 16 2 xpP2Nz21X01010001 :=
  Done.join (x := xpP2Nz21X01010001) (by decide +kernel) pP2Nz21X010100010 pP2Nz21X010100011
private theorem pP2Nz21X0101000 : Done 16 2 xcheckJobP2NB210 :=
  Done.join (x := xcheckJobP2NB210) (by decide +kernel) pP2Nz21X01010000 pP2Nz21X01010001
private def xcheckJobP2NB211 := (((((((Job.root (roots false) 2 false ordinary0).child false).child true).child false).child true).child false).child false).child true
private theorem pP2Nz21X0101001 : Done 16 2 xcheckJobP2NB211 := ⟨by decide +kernel⟩
theorem checkJobP2NB21 : Done 16 2 (((((((Job.root (roots false) 2 false ordinary0).child false).child true).child false).child true).child false).child false) :=
  Done.join (x := (((((((Job.root (roots false) 2 false ordinary0).child false).child true).child false).child true).child false).child false)) (by decide +kernel) pP2Nz21X0101000 pP2Nz21X0101001

#print axioms FivePairs.ChartData.checkJobP2NB21

end FivePairs.ChartData
