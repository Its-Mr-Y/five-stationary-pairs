module

public import JobsP5PG0
public import JobsP5PG1

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP5P0 := (Job.root (roots false) 5 true ordinary0).child false
private def xpP5PzMasterX00 := xcheckJobP5P0.child false
private def xpP5PzMasterX01 := xcheckJobP5P0.child true
private theorem pP5PzMasterX0 : Done 16 5 xcheckJobP5P0 :=
  Done.join (x := xcheckJobP5P0) (by decide +kernel) checkJobP5PB0 checkJobP5PB1
private def xcheckJobP5P1 := (Job.root (roots false) 5 true ordinary0).child true
private def xpP5PzMasterX10 := xcheckJobP5P1.child false
private def xpP5PzMasterX11 := xcheckJobP5P1.child true
private def xpP5PzMasterX110 := xpP5PzMasterX11.child false
private def xpP5PzMasterX111 := xpP5PzMasterX11.child true
private def xpP5PzMasterX1110 := xpP5PzMasterX111.child false
private theorem pP5PzMasterX1110 : Done 16 5 xpP5PzMasterX1110 := ⟨by decide +kernel⟩
private def xpP5PzMasterX1111 := xpP5PzMasterX111.child true
private def xpP5PzMasterX11110 := xpP5PzMasterX1111.child false
private theorem pP5PzMasterX11110 : Done 16 5 xpP5PzMasterX11110 := ⟨by decide +kernel⟩
private def xpP5PzMasterX11111 := xpP5PzMasterX1111.child true
private def xpP5PzMasterX111110 := xpP5PzMasterX11111.child false
private theorem pP5PzMasterX111110 : Done 16 5 xpP5PzMasterX111110 := ⟨by decide +kernel⟩
private def xpP5PzMasterX111111 := xpP5PzMasterX11111.child true
private def xpP5PzMasterX1111110 := xpP5PzMasterX111111.child false
private def xpP5PzMasterX1111111 := xpP5PzMasterX111111.child true
private theorem pP5PzMasterX111111 : Done 16 5 xpP5PzMasterX111111 :=
  Done.join (x := xpP5PzMasterX111111) (by decide +kernel) checkJobP5PB4 checkJobP5PB5
private theorem pP5PzMasterX11111 : Done 16 5 xpP5PzMasterX11111 :=
  Done.join (x := xpP5PzMasterX11111) (by decide +kernel) pP5PzMasterX111110 pP5PzMasterX111111
private theorem pP5PzMasterX1111 : Done 16 5 xpP5PzMasterX1111 :=
  Done.join (x := xpP5PzMasterX1111) (by decide +kernel) pP5PzMasterX11110 pP5PzMasterX11111
private theorem pP5PzMasterX111 : Done 16 5 xpP5PzMasterX111 :=
  Done.join (x := xpP5PzMasterX111) (by decide +kernel) pP5PzMasterX1110 pP5PzMasterX1111
private theorem pP5PzMasterX11 : Done 16 5 xpP5PzMasterX11 :=
  Done.join (x := xpP5PzMasterX11) (by decide +kernel) checkJobP5PB3 pP5PzMasterX111
private theorem pP5PzMasterX1 : Done 16 5 xcheckJobP5P1 :=
  Done.join (x := xcheckJobP5P1) (by decide +kernel) checkJobP5PB2 pP5PzMasterX11
theorem checkJobP5P : Done 16 5 (Job.root (roots false) 5 true ordinary0) :=
  Done.join (x := (Job.root (roots false) 5 true ordinary0)) (by decide +kernel) pP5PzMasterX0 pP5PzMasterX1

#print axioms FivePairs.ChartData.checkJobP5P
end FivePairs.ChartData
