module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP6NB00 := ((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child false).child false).child false).child false).child false).child false
private def xpP6Nz0X000000000 := xcheckJobP6NB00.child false
private theorem pP6Nz0X000000000 : Done 16 6 xpP6Nz0X000000000 := ⟨by decide +kernel⟩
private def xpP6Nz0X000000001 := xcheckJobP6NB00.child true
private def xpP6Nz0X0000000010 := xpP6Nz0X000000001.child false
private theorem pP6Nz0X0000000010 : Done 16 6 xpP6Nz0X0000000010 := ⟨by decide +kernel⟩
private def xpP6Nz0X0000000011 := xpP6Nz0X000000001.child true
private def xpP6Nz0X00000000110 := xpP6Nz0X0000000011.child false
private def xpP6Nz0X000000001100 := xpP6Nz0X00000000110.child false
private def xpP6Nz0X0000000011000 := xpP6Nz0X000000001100.child false
private theorem pP6Nz0X0000000011000 : Done 16 6 xpP6Nz0X0000000011000 := ⟨by decide +kernel⟩
private def xpP6Nz0X0000000011001 := xpP6Nz0X000000001100.child true
private theorem pP6Nz0X0000000011001 : Done 16 6 xpP6Nz0X0000000011001 := ⟨by decide +kernel⟩
private theorem pP6Nz0X000000001100 : Done 16 6 xpP6Nz0X000000001100 :=
  Done.join (x := xpP6Nz0X000000001100) (by decide +kernel) pP6Nz0X0000000011000 pP6Nz0X0000000011001
private def xpP6Nz0X000000001101 := xpP6Nz0X00000000110.child true
private theorem pP6Nz0X000000001101 : Done 16 6 xpP6Nz0X000000001101 := ⟨by decide +kernel⟩
private theorem pP6Nz0X00000000110 : Done 16 6 xpP6Nz0X00000000110 :=
  Done.join (x := xpP6Nz0X00000000110) (by decide +kernel) pP6Nz0X000000001100 pP6Nz0X000000001101
private def xpP6Nz0X00000000111 := xpP6Nz0X0000000011.child true
private def xpP6Nz0X000000001110 := xpP6Nz0X00000000111.child false
private theorem pP6Nz0X000000001110 : Done 16 6 xpP6Nz0X000000001110 := ⟨by decide +kernel⟩
private def xpP6Nz0X000000001111 := xpP6Nz0X00000000111.child true
private theorem pP6Nz0X000000001111 : Done 16 6 xpP6Nz0X000000001111 := ⟨by decide +kernel⟩
private theorem pP6Nz0X00000000111 : Done 16 6 xpP6Nz0X00000000111 :=
  Done.join (x := xpP6Nz0X00000000111) (by decide +kernel) pP6Nz0X000000001110 pP6Nz0X000000001111
private theorem pP6Nz0X0000000011 : Done 16 6 xpP6Nz0X0000000011 :=
  Done.join (x := xpP6Nz0X0000000011) (by decide +kernel) pP6Nz0X00000000110 pP6Nz0X00000000111
private theorem pP6Nz0X000000001 : Done 16 6 xpP6Nz0X000000001 :=
  Done.join (x := xpP6Nz0X000000001) (by decide +kernel) pP6Nz0X0000000010 pP6Nz0X0000000011
private theorem pP6Nz0X00000000 : Done 16 6 xcheckJobP6NB00 :=
  Done.join (x := xcheckJobP6NB00) (by decide +kernel) pP6Nz0X000000000 pP6Nz0X000000001
private def xcheckJobP6NB01 := ((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child false).child false).child false).child false).child false).child true
private def xpP6Nz0X000000010 := xcheckJobP6NB01.child false
private theorem pP6Nz0X000000010 : Done 16 6 xpP6Nz0X000000010 := ⟨by decide +kernel⟩
private def xpP6Nz0X000000011 := xcheckJobP6NB01.child true
private def xpP6Nz0X0000000110 := xpP6Nz0X000000011.child false
private theorem pP6Nz0X0000000110 : Done 16 6 xpP6Nz0X0000000110 := ⟨by decide +kernel⟩
private def xpP6Nz0X0000000111 := xpP6Nz0X000000011.child true
private def xpP6Nz0X00000001110 := xpP6Nz0X0000000111.child false
private def xpP6Nz0X000000011100 := xpP6Nz0X00000001110.child false
private theorem pP6Nz0X000000011100 : Done 16 6 xpP6Nz0X000000011100 := ⟨by decide +kernel⟩
private def xpP6Nz0X000000011101 := xpP6Nz0X00000001110.child true
private theorem pP6Nz0X000000011101 : Done 16 6 xpP6Nz0X000000011101 := ⟨by decide +kernel⟩
private theorem pP6Nz0X00000001110 : Done 16 6 xpP6Nz0X00000001110 :=
  Done.join (x := xpP6Nz0X00000001110) (by decide +kernel) pP6Nz0X000000011100 pP6Nz0X000000011101
private def xpP6Nz0X00000001111 := xpP6Nz0X0000000111.child true
private theorem pP6Nz0X00000001111 : Done 16 6 xpP6Nz0X00000001111 := ⟨by decide +kernel⟩
private theorem pP6Nz0X0000000111 : Done 16 6 xpP6Nz0X0000000111 :=
  Done.join (x := xpP6Nz0X0000000111) (by decide +kernel) pP6Nz0X00000001110 pP6Nz0X00000001111
private theorem pP6Nz0X000000011 : Done 16 6 xpP6Nz0X000000011 :=
  Done.join (x := xpP6Nz0X000000011) (by decide +kernel) pP6Nz0X0000000110 pP6Nz0X0000000111
private theorem pP6Nz0X00000001 : Done 16 6 xcheckJobP6NB01 :=
  Done.join (x := xcheckJobP6NB01) (by decide +kernel) pP6Nz0X000000010 pP6Nz0X000000011
theorem checkJobP6NB0 : Done 16 6 ((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child false).child false).child false).child false).child false) :=
  Done.join (x := ((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child false).child false).child false).child false).child false)) (by decide +kernel) pP6Nz0X00000000 pP6Nz0X00000001

#print axioms FivePairs.ChartData.checkJobP6NB0

end FivePairs.ChartData
