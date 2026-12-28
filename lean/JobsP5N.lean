module

public import JobsP5NG0
public import JobsP5NG1

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP5N0 := (Job.root (roots false) 5 false ordinary0).child false
private def xpP5NzMasterX00 := xcheckJobP5N0.child false
private def xpP5NzMasterX000 := xpP5NzMasterX00.child false
private def xpP5NzMasterX0000 := xpP5NzMasterX000.child false
private def xpP5NzMasterX00000 := xpP5NzMasterX0000.child false
private def xpP5NzMasterX00001 := xpP5NzMasterX0000.child true
private theorem pP5NzMasterX0000 : Done 16 5 xpP5NzMasterX0000 :=
  Done.join (x := xpP5NzMasterX0000) (by decide +kernel) checkJobP5NB0 checkJobP5NB1
private def xpP5NzMasterX0001 := xpP5NzMasterX000.child true
private theorem pP5NzMasterX000 : Done 16 5 xpP5NzMasterX000 :=
  Done.join (x := xpP5NzMasterX000) (by decide +kernel) pP5NzMasterX0000 checkJobP5NB2
private def xpP5NzMasterX001 := xpP5NzMasterX00.child true
private theorem pP5NzMasterX00 : Done 16 5 xpP5NzMasterX00 :=
  Done.join (x := xpP5NzMasterX00) (by decide +kernel) pP5NzMasterX000 checkJobP5NB3
private def xpP5NzMasterX01 := xcheckJobP5N0.child true
private theorem pP5NzMasterX0 : Done 16 5 xcheckJobP5N0 :=
  Done.join (x := xcheckJobP5N0) (by decide +kernel) pP5NzMasterX00 checkJobP5NB4
private def xcheckJobP5N1 := (Job.root (roots false) 5 false ordinary0).child true
theorem checkJobP5N : Done 16 5 (Job.root (roots false) 5 false ordinary0) :=
  Done.join (x := (Job.root (roots false) 5 false ordinary0)) (by decide +kernel) pP5NzMasterX0 checkJobP5NB5

#print axioms FivePairs.ChartData.checkJobP5N
end FivePairs.ChartData
