module

public import JobsM3NG0
public import JobsM3NG1

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM3N0 := (Job.root (roots true) 3 false ordinary1).child false
private def xpM3NzMasterX00 := xcheckJobM3N0.child false
private def xpM3NzMasterX000 := xpM3NzMasterX00.child false
private def xpM3NzMasterX001 := xpM3NzMasterX00.child true
private theorem pM3NzMasterX00 : Done 16 3 xpM3NzMasterX00 :=
  Done.join (x := xpM3NzMasterX00) (by decide +kernel) checkJobM3NB0 checkJobM3NB1
private def xpM3NzMasterX01 := xcheckJobM3N0.child true
private theorem pM3NzMasterX0 : Done 16 3 xcheckJobM3N0 :=
  Done.join (x := xcheckJobM3N0) (by decide +kernel) pM3NzMasterX00 checkJobM3NB2
private def xcheckJobM3N1 := (Job.root (roots true) 3 false ordinary1).child true
theorem checkJobM3N : Done 16 3 (Job.root (roots true) 3 false ordinary1) :=
  Done.join (x := (Job.root (roots true) 3 false ordinary1)) (by decide +kernel) pM3NzMasterX0 checkJobM3NB3

#print axioms FivePairs.ChartData.checkJobM3N
end FivePairs.ChartData
