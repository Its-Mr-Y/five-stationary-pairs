module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP2NB80 := (((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child true).child false
private def xpP2Nz8X0000001100 := xcheckJobP2NB80.child false
private def xpP2Nz8X00000011000 := xpP2Nz8X0000001100.child false
private def xpP2Nz8X000000110000 := xpP2Nz8X00000011000.child false
private theorem pP2Nz8X000000110000 : Done 16 2 xpP2Nz8X000000110000 := ⟨by decide +kernel⟩
private def xpP2Nz8X000000110001 := xpP2Nz8X00000011000.child true
private def xpP2Nz8X0000001100010 := xpP2Nz8X000000110001.child false
private theorem pP2Nz8X0000001100010 : Done 16 2 xpP2Nz8X0000001100010 := ⟨by decide +kernel⟩
private def xpP2Nz8X0000001100011 := xpP2Nz8X000000110001.child true
private def xpP2Nz8X00000011000110 := xpP2Nz8X0000001100011.child false
private theorem pP2Nz8X00000011000110 : Done 16 2 xpP2Nz8X00000011000110 := ⟨by decide +kernel⟩
private def xpP2Nz8X00000011000111 := xpP2Nz8X0000001100011.child true
private theorem pP2Nz8X00000011000111 : Done 16 2 xpP2Nz8X00000011000111 := ⟨by decide +kernel⟩
private theorem pP2Nz8X0000001100011 : Done 16 2 xpP2Nz8X0000001100011 :=
  Done.join (x := xpP2Nz8X0000001100011) (by decide +kernel) pP2Nz8X00000011000110 pP2Nz8X00000011000111
private theorem pP2Nz8X000000110001 : Done 16 2 xpP2Nz8X000000110001 :=
  Done.join (x := xpP2Nz8X000000110001) (by decide +kernel) pP2Nz8X0000001100010 pP2Nz8X0000001100011
private theorem pP2Nz8X00000011000 : Done 16 2 xpP2Nz8X00000011000 :=
  Done.join (x := xpP2Nz8X00000011000) (by decide +kernel) pP2Nz8X000000110000 pP2Nz8X000000110001
private def xpP2Nz8X00000011001 := xpP2Nz8X0000001100.child true
private theorem pP2Nz8X00000011001 : Done 16 2 xpP2Nz8X00000011001 := ⟨by decide +kernel⟩
private theorem pP2Nz8X0000001100 : Done 16 2 xpP2Nz8X0000001100 :=
  Done.join (x := xpP2Nz8X0000001100) (by decide +kernel) pP2Nz8X00000011000 pP2Nz8X00000011001
private def xpP2Nz8X0000001101 := xcheckJobP2NB80.child true
private theorem pP2Nz8X0000001101 : Done 16 2 xpP2Nz8X0000001101 := ⟨by decide +kernel⟩
private theorem pP2Nz8X000000110 : Done 16 2 xcheckJobP2NB80 :=
  Done.join (x := xcheckJobP2NB80) (by decide +kernel) pP2Nz8X0000001100 pP2Nz8X0000001101
private def xcheckJobP2NB81 := (((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child true).child true
private def xpP2Nz8X0000001110 := xcheckJobP2NB81.child false
private def xpP2Nz8X00000011100 := xpP2Nz8X0000001110.child false
private def xpP2Nz8X000000111000 := xpP2Nz8X00000011100.child false
private def xpP2Nz8X0000001110000 := xpP2Nz8X000000111000.child false
private theorem pP2Nz8X0000001110000 : Done 16 2 xpP2Nz8X0000001110000 := ⟨by decide +kernel⟩
private def xpP2Nz8X0000001110001 := xpP2Nz8X000000111000.child true
private theorem pP2Nz8X0000001110001 : Done 16 2 xpP2Nz8X0000001110001 := ⟨by decide +kernel⟩
private theorem pP2Nz8X000000111000 : Done 16 2 xpP2Nz8X000000111000 :=
  Done.join (x := xpP2Nz8X000000111000) (by decide +kernel) pP2Nz8X0000001110000 pP2Nz8X0000001110001
private def xpP2Nz8X000000111001 := xpP2Nz8X00000011100.child true
private theorem pP2Nz8X000000111001 : Done 16 2 xpP2Nz8X000000111001 := ⟨by decide +kernel⟩
private theorem pP2Nz8X00000011100 : Done 16 2 xpP2Nz8X00000011100 :=
  Done.join (x := xpP2Nz8X00000011100) (by decide +kernel) pP2Nz8X000000111000 pP2Nz8X000000111001
private def xpP2Nz8X00000011101 := xpP2Nz8X0000001110.child true
private theorem pP2Nz8X00000011101 : Done 16 2 xpP2Nz8X00000011101 := ⟨by decide +kernel⟩
private theorem pP2Nz8X0000001110 : Done 16 2 xpP2Nz8X0000001110 :=
  Done.join (x := xpP2Nz8X0000001110) (by decide +kernel) pP2Nz8X00000011100 pP2Nz8X00000011101
private def xpP2Nz8X0000001111 := xcheckJobP2NB81.child true
private theorem pP2Nz8X0000001111 : Done 16 2 xpP2Nz8X0000001111 := ⟨by decide +kernel⟩
private theorem pP2Nz8X000000111 : Done 16 2 xcheckJobP2NB81 :=
  Done.join (x := xcheckJobP2NB81) (by decide +kernel) pP2Nz8X0000001110 pP2Nz8X0000001111
theorem checkJobP2NB8 : Done 16 2 (((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child true) :=
  Done.join (x := (((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child true)) (by decide +kernel) pP2Nz8X000000110 pP2Nz8X000000111

#print axioms FivePairs.ChartData.checkJobP2NB8

private def xcheckJobP2NB90 := (((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child false).child true).child false
private theorem pP2Nz9X0000010 : Done 16 2 xcheckJobP2NB90 := ⟨by decide +kernel⟩
private def xcheckJobP2NB91 := (((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child false).child true).child true
private def xpP2Nz9X00000110 := xcheckJobP2NB91.child false
private theorem pP2Nz9X00000110 : Done 16 2 xpP2Nz9X00000110 := ⟨by decide +kernel⟩
private def xpP2Nz9X00000111 := xcheckJobP2NB91.child true
private theorem pP2Nz9X00000111 : Done 16 2 xpP2Nz9X00000111 := ⟨by decide +kernel⟩
private theorem pP2Nz9X0000011 : Done 16 2 xcheckJobP2NB91 :=
  Done.join (x := xcheckJobP2NB91) (by decide +kernel) pP2Nz9X00000110 pP2Nz9X00000111
theorem checkJobP2NB9 : Done 16 2 (((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child false).child true) :=
  Done.join (x := (((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child false).child true)) (by decide +kernel) pP2Nz9X0000010 pP2Nz9X0000011

#print axioms FivePairs.ChartData.checkJobP2NB9

end FivePairs.ChartData
