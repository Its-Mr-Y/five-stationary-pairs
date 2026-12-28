module

public import JobsP3PG0
public import JobsP3PG1
public import JobsP3PG2

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP3P0 := (Job.root (roots false) 3 true ordinary0).child false
private def xpP3PzMasterX00 := xcheckJobP3P0.child false
private def xpP3PzMasterX01 := xcheckJobP3P0.child true
private theorem pP3PzMasterX0 : Done 16 3 xcheckJobP3P0 :=
  Done.join (x := xcheckJobP3P0) (by decide +kernel) checkJobP3PB0 checkJobP3PB1
private def xcheckJobP3P1 := (Job.root (roots false) 3 true ordinary0).child true
private def xpP3PzMasterX10 := xcheckJobP3P1.child false
private def xpP3PzMasterX11 := xcheckJobP3P1.child true
private def xpP3PzMasterX110 := xpP3PzMasterX11.child false
private def xpP3PzMasterX111 := xpP3PzMasterX11.child true
private def xpP3PzMasterX1110 := xpP3PzMasterX111.child false
private def xpP3PzMasterX1111 := xpP3PzMasterX111.child true
private def xpP3PzMasterX11110 := xpP3PzMasterX1111.child false
private def xpP3PzMasterX11111 := xpP3PzMasterX1111.child true
private theorem pP3PzMasterX1111 : Done 16 3 xpP3PzMasterX1111 :=
  Done.join (x := xpP3PzMasterX1111) (by decide +kernel) checkJobP3PB5 checkJobP3PB6
private theorem pP3PzMasterX111 : Done 16 3 xpP3PzMasterX111 :=
  Done.join (x := xpP3PzMasterX111) (by decide +kernel) checkJobP3PB4 pP3PzMasterX1111
private theorem pP3PzMasterX11 : Done 16 3 xpP3PzMasterX11 :=
  Done.join (x := xpP3PzMasterX11) (by decide +kernel) checkJobP3PB3 pP3PzMasterX111
private theorem pP3PzMasterX1 : Done 16 3 xcheckJobP3P1 :=
  Done.join (x := xcheckJobP3P1) (by decide +kernel) checkJobP3PB2 pP3PzMasterX11
theorem checkJobP3P : Done 16 3 (Job.root (roots false) 3 true ordinary0) :=
  Done.join (x := (Job.root (roots false) 3 true ordinary0)) (by decide +kernel) pP3PzMasterX0 pP3PzMasterX1

#print axioms FivePairs.ChartData.checkJobP3P
end FivePairs.ChartData
