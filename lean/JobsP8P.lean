module

public import JobsP8PG0
public import JobsP8PG1

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP8P0 := (Job.root (roots false) 8 true ordinary0).child false
private def xcheckJobP8P1 := (Job.root (roots false) 8 true ordinary0).child true
private def xpP8PzMasterX10 := xcheckJobP8P1.child false
private def xpP8PzMasterX11 := xcheckJobP8P1.child true
private def xpP8PzMasterX110 := xpP8PzMasterX11.child false
private theorem pP8PzMasterX110 : Done 16 8 xpP8PzMasterX110 := ⟨by decide +kernel⟩
private def xpP8PzMasterX111 := xpP8PzMasterX11.child true
private def xpP8PzMasterX1110 := xpP8PzMasterX111.child false
private theorem pP8PzMasterX1110 : Done 16 8 xpP8PzMasterX1110 := ⟨by decide +kernel⟩
private def xpP8PzMasterX1111 := xpP8PzMasterX111.child true
private def xpP8PzMasterX11110 := xpP8PzMasterX1111.child false
private def xpP8PzMasterX11111 := xpP8PzMasterX1111.child true
private def xpP8PzMasterX111110 := xpP8PzMasterX11111.child false
private def xpP8PzMasterX111111 := xpP8PzMasterX11111.child true
private def xpP8PzMasterX1111110 := xpP8PzMasterX111111.child false
private def xpP8PzMasterX1111111 := xpP8PzMasterX111111.child true
private def xpP8PzMasterX11111110 := xpP8PzMasterX1111111.child false
private theorem pP8PzMasterX11111110 : Done 16 8 xpP8PzMasterX11111110 := ⟨by decide +kernel⟩
private def xpP8PzMasterX11111111 := xpP8PzMasterX1111111.child true
private def xpP8PzMasterX111111110 := xpP8PzMasterX11111111.child false
private theorem pP8PzMasterX111111110 : Done 16 8 xpP8PzMasterX111111110 := ⟨by decide +kernel⟩
private def xpP8PzMasterX111111111 := xpP8PzMasterX11111111.child true
private def xpP8PzMasterX1111111110 := xpP8PzMasterX111111111.child false
private def xpP8PzMasterX1111111111 := xpP8PzMasterX111111111.child true
private theorem pP8PzMasterX111111111 : Done 16 8 xpP8PzMasterX111111111 :=
  Done.join (x := xpP8PzMasterX111111111) (by decide +kernel) checkJobP8PB5 checkJobP8PB6
private theorem pP8PzMasterX11111111 : Done 16 8 xpP8PzMasterX11111111 :=
  Done.join (x := xpP8PzMasterX11111111) (by decide +kernel) pP8PzMasterX111111110 pP8PzMasterX111111111
private theorem pP8PzMasterX1111111 : Done 16 8 xpP8PzMasterX1111111 :=
  Done.join (x := xpP8PzMasterX1111111) (by decide +kernel) pP8PzMasterX11111110 pP8PzMasterX11111111
private theorem pP8PzMasterX111111 : Done 16 8 xpP8PzMasterX111111 :=
  Done.join (x := xpP8PzMasterX111111) (by decide +kernel) checkJobP8PB4 pP8PzMasterX1111111
private theorem pP8PzMasterX11111 : Done 16 8 xpP8PzMasterX11111 :=
  Done.join (x := xpP8PzMasterX11111) (by decide +kernel) checkJobP8PB3 pP8PzMasterX111111
private theorem pP8PzMasterX1111 : Done 16 8 xpP8PzMasterX1111 :=
  Done.join (x := xpP8PzMasterX1111) (by decide +kernel) checkJobP8PB2 pP8PzMasterX11111
private theorem pP8PzMasterX111 : Done 16 8 xpP8PzMasterX111 :=
  Done.join (x := xpP8PzMasterX111) (by decide +kernel) pP8PzMasterX1110 pP8PzMasterX1111
private theorem pP8PzMasterX11 : Done 16 8 xpP8PzMasterX11 :=
  Done.join (x := xpP8PzMasterX11) (by decide +kernel) pP8PzMasterX110 pP8PzMasterX111
private theorem pP8PzMasterX1 : Done 16 8 xcheckJobP8P1 :=
  Done.join (x := xcheckJobP8P1) (by decide +kernel) checkJobP8PB1 pP8PzMasterX11
theorem checkJobP8P : Done 16 8 (Job.root (roots false) 8 true ordinary0) :=
  Done.join (x := (Job.root (roots false) 8 true ordinary0)) (by decide +kernel) checkJobP8PB0 pP8PzMasterX1

#print axioms FivePairs.ChartData.checkJobP8P
end FivePairs.ChartData
