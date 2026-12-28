module

public import JobsP3NG0
public import JobsP3NG1
public import JobsP3NG2

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP3N0 := (Job.root (roots false) 3 false ordinary0).child false
private def xpP3NzMasterX00 := xcheckJobP3N0.child false
private def xpP3NzMasterX01 := xcheckJobP3N0.child true
private theorem pP3NzMasterX0 : Done 16 3 xcheckJobP3N0 :=
  Done.join (x := xcheckJobP3N0) (by decide +kernel) checkJobP3NB0 checkJobP3NB1
private def xcheckJobP3N1 := (Job.root (roots false) 3 false ordinary0).child true
private def xpP3NzMasterX10 := xcheckJobP3N1.child false
private def xpP3NzMasterX11 := xcheckJobP3N1.child true
private def xpP3NzMasterX110 := xpP3NzMasterX11.child false
private def xpP3NzMasterX111 := xpP3NzMasterX11.child true
private def xpP3NzMasterX1110 := xpP3NzMasterX111.child false
private def xpP3NzMasterX1111 := xpP3NzMasterX111.child true
private def xpP3NzMasterX11110 := xpP3NzMasterX1111.child false
private def xpP3NzMasterX11111 := xpP3NzMasterX1111.child true
private theorem pP3NzMasterX1111 : Done 16 3 xpP3NzMasterX1111 :=
  Done.join (x := xpP3NzMasterX1111) (by decide +kernel) checkJobP3NB5 checkJobP3NB6
private theorem pP3NzMasterX111 : Done 16 3 xpP3NzMasterX111 :=
  Done.join (x := xpP3NzMasterX111) (by decide +kernel) checkJobP3NB4 pP3NzMasterX1111
private theorem pP3NzMasterX11 : Done 16 3 xpP3NzMasterX11 :=
  Done.join (x := xpP3NzMasterX11) (by decide +kernel) checkJobP3NB3 pP3NzMasterX111
private theorem pP3NzMasterX1 : Done 16 3 xcheckJobP3N1 :=
  Done.join (x := xcheckJobP3N1) (by decide +kernel) checkJobP3NB2 pP3NzMasterX11
theorem checkJobP3N : Done 16 3 (Job.root (roots false) 3 false ordinary0) :=
  Done.join (x := (Job.root (roots false) 3 false ordinary0)) (by decide +kernel) pP3NzMasterX0 pP3NzMasterX1

#print axioms FivePairs.ChartData.checkJobP3N
end FivePairs.ChartData
