module

public import JobsM3PG0
public import JobsM3PG1

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM3P0 := (Job.root (roots true) 3 true ordinary1).child false
private def xpM3PzMasterX00 := xcheckJobM3P0.child false
private def xpM3PzMasterX000 := xpM3PzMasterX00.child false
private def xpM3PzMasterX001 := xpM3PzMasterX00.child true
private theorem pM3PzMasterX00 : Done 16 3 xpM3PzMasterX00 :=
  Done.join (x := xpM3PzMasterX00) (by decide +kernel) checkJobM3PB0 checkJobM3PB1
private def xpM3PzMasterX01 := xcheckJobM3P0.child true
private theorem pM3PzMasterX0 : Done 16 3 xcheckJobM3P0 :=
  Done.join (x := xcheckJobM3P0) (by decide +kernel) pM3PzMasterX00 checkJobM3PB2
private def xcheckJobM3P1 := (Job.root (roots true) 3 true ordinary1).child true
theorem checkJobM3P : Done 16 3 (Job.root (roots true) 3 true ordinary1) :=
  Done.join (x := (Job.root (roots true) 3 true ordinary1)) (by decide +kernel) pM3PzMasterX0 checkJobM3PB3

#print axioms FivePairs.ChartData.checkJobM3P
end FivePairs.ChartData
