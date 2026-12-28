module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM1NB90 := (((((((Job.root (roots true) 1 false ordinary1).child false).child false).child true).child false).child false).child true).child false
private def xpM1Nz9X00100100 := xcheckJobM1NB90.child false
private def xpM1Nz9X001001000 := xpM1Nz9X00100100.child false
private def xpM1Nz9X0010010000 := xpM1Nz9X001001000.child false
private theorem pM1Nz9X0010010000 : Done 16 1 xpM1Nz9X0010010000 := ⟨by decide +kernel⟩
private def xpM1Nz9X0010010001 := xpM1Nz9X001001000.child true
private def xpM1Nz9X00100100010 := xpM1Nz9X0010010001.child false
private theorem pM1Nz9X00100100010 : Done 16 1 xpM1Nz9X00100100010 := ⟨by decide +kernel⟩
private def xpM1Nz9X00100100011 := xpM1Nz9X0010010001.child true
private theorem pM1Nz9X00100100011 : Done 16 1 xpM1Nz9X00100100011 := ⟨by decide +kernel⟩
private theorem pM1Nz9X0010010001 : Done 16 1 xpM1Nz9X0010010001 :=
  Done.join (x := xpM1Nz9X0010010001) (by decide +kernel) pM1Nz9X00100100010 pM1Nz9X00100100011
private theorem pM1Nz9X001001000 : Done 16 1 xpM1Nz9X001001000 :=
  Done.join (x := xpM1Nz9X001001000) (by decide +kernel) pM1Nz9X0010010000 pM1Nz9X0010010001
private def xpM1Nz9X001001001 := xpM1Nz9X00100100.child true
private def xpM1Nz9X0010010010 := xpM1Nz9X001001001.child false
private theorem pM1Nz9X0010010010 : Done 16 1 xpM1Nz9X0010010010 := ⟨by decide +kernel⟩
private def xpM1Nz9X0010010011 := xpM1Nz9X001001001.child true
private theorem pM1Nz9X0010010011 : Done 16 1 xpM1Nz9X0010010011 := ⟨by decide +kernel⟩
private theorem pM1Nz9X001001001 : Done 16 1 xpM1Nz9X001001001 :=
  Done.join (x := xpM1Nz9X001001001) (by decide +kernel) pM1Nz9X0010010010 pM1Nz9X0010010011
private theorem pM1Nz9X00100100 : Done 16 1 xpM1Nz9X00100100 :=
  Done.join (x := xpM1Nz9X00100100) (by decide +kernel) pM1Nz9X001001000 pM1Nz9X001001001
private def xpM1Nz9X00100101 := xcheckJobM1NB90.child true
private def xpM1Nz9X001001010 := xpM1Nz9X00100101.child false
private def xpM1Nz9X0010010100 := xpM1Nz9X001001010.child false
private theorem pM1Nz9X0010010100 : Done 16 1 xpM1Nz9X0010010100 := ⟨by decide +kernel⟩
private def xpM1Nz9X0010010101 := xpM1Nz9X001001010.child true
private def xpM1Nz9X00100101010 := xpM1Nz9X0010010101.child false
private theorem pM1Nz9X00100101010 : Done 16 1 xpM1Nz9X00100101010 := ⟨by decide +kernel⟩
private def xpM1Nz9X00100101011 := xpM1Nz9X0010010101.child true
private theorem pM1Nz9X00100101011 : Done 16 1 xpM1Nz9X00100101011 := ⟨by decide +kernel⟩
private theorem pM1Nz9X0010010101 : Done 16 1 xpM1Nz9X0010010101 :=
  Done.join (x := xpM1Nz9X0010010101) (by decide +kernel) pM1Nz9X00100101010 pM1Nz9X00100101011
private theorem pM1Nz9X001001010 : Done 16 1 xpM1Nz9X001001010 :=
  Done.join (x := xpM1Nz9X001001010) (by decide +kernel) pM1Nz9X0010010100 pM1Nz9X0010010101
private def xpM1Nz9X001001011 := xpM1Nz9X00100101.child true
private def xpM1Nz9X0010010110 := xpM1Nz9X001001011.child false
private def xpM1Nz9X00100101100 := xpM1Nz9X0010010110.child false
private theorem pM1Nz9X00100101100 : Done 16 1 xpM1Nz9X00100101100 := ⟨by decide +kernel⟩
private def xpM1Nz9X00100101101 := xpM1Nz9X0010010110.child true
private theorem pM1Nz9X00100101101 : Done 16 1 xpM1Nz9X00100101101 := ⟨by decide +kernel⟩
private theorem pM1Nz9X0010010110 : Done 16 1 xpM1Nz9X0010010110 :=
  Done.join (x := xpM1Nz9X0010010110) (by decide +kernel) pM1Nz9X00100101100 pM1Nz9X00100101101
private def xpM1Nz9X0010010111 := xpM1Nz9X001001011.child true
private theorem pM1Nz9X0010010111 : Done 16 1 xpM1Nz9X0010010111 := ⟨by decide +kernel⟩
private theorem pM1Nz9X001001011 : Done 16 1 xpM1Nz9X001001011 :=
  Done.join (x := xpM1Nz9X001001011) (by decide +kernel) pM1Nz9X0010010110 pM1Nz9X0010010111
private theorem pM1Nz9X00100101 : Done 16 1 xpM1Nz9X00100101 :=
  Done.join (x := xpM1Nz9X00100101) (by decide +kernel) pM1Nz9X001001010 pM1Nz9X001001011
private theorem pM1Nz9X0010010 : Done 16 1 xcheckJobM1NB90 :=
  Done.join (x := xcheckJobM1NB90) (by decide +kernel) pM1Nz9X00100100 pM1Nz9X00100101
private def xcheckJobM1NB91 := (((((((Job.root (roots true) 1 false ordinary1).child false).child false).child true).child false).child false).child true).child true
private theorem pM1Nz9X0010011 : Done 16 1 xcheckJobM1NB91 := ⟨by decide +kernel⟩
theorem checkJobM1NB9 : Done 16 1 (((((((Job.root (roots true) 1 false ordinary1).child false).child false).child true).child false).child false).child true) :=
  Done.join (x := (((((((Job.root (roots true) 1 false ordinary1).child false).child false).child true).child false).child false).child true)) (by decide +kernel) pM1Nz9X0010010 pM1Nz9X0010011

#print axioms FivePairs.ChartData.checkJobM1NB9

end FivePairs.ChartData
