module

public import JobsM6NG0
public import JobsM6NG1

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM6N0 := (Job.root (roots true) 6 false ordinary1).child false
private def xpM6NzMasterX00 := xcheckJobM6N0.child false
private def xpM6NzMasterX000 := xpM6NzMasterX00.child false
private def xpM6NzMasterX001 := xpM6NzMasterX00.child true
private theorem pM6NzMasterX00 : Done 16 6 xpM6NzMasterX00 :=
  Done.join (x := xpM6NzMasterX00) (by decide +kernel) checkJobM6NB0 checkJobM6NB1
private def xpM6NzMasterX01 := xcheckJobM6N0.child true
private theorem pM6NzMasterX0 : Done 16 6 xcheckJobM6N0 :=
  Done.join (x := xcheckJobM6N0) (by decide +kernel) pM6NzMasterX00 checkJobM6NB2
private def xcheckJobM6N1 := (Job.root (roots true) 6 false ordinary1).child true
theorem checkJobM6N : Done 16 6 (Job.root (roots true) 6 false ordinary1) :=
  Done.join (x := (Job.root (roots true) 6 false ordinary1)) (by decide +kernel) pM6NzMasterX0 checkJobM6NB3

#print axioms FivePairs.ChartData.checkJobM6N
end FivePairs.ChartData
