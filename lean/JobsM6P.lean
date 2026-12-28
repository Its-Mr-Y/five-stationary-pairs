module

public import JobsM6PG0
public import JobsM6PG1

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM6P0 := (Job.root (roots true) 6 true ordinary1).child false
private def xpM6PzMasterX00 := xcheckJobM6P0.child false
private def xpM6PzMasterX000 := xpM6PzMasterX00.child false
private def xpM6PzMasterX001 := xpM6PzMasterX00.child true
private theorem pM6PzMasterX00 : Done 16 6 xpM6PzMasterX00 :=
  Done.join (x := xpM6PzMasterX00) (by decide +kernel) checkJobM6PB0 checkJobM6PB1
private def xpM6PzMasterX01 := xcheckJobM6P0.child true
private theorem pM6PzMasterX0 : Done 16 6 xcheckJobM6P0 :=
  Done.join (x := xcheckJobM6P0) (by decide +kernel) pM6PzMasterX00 checkJobM6PB2
private def xcheckJobM6P1 := (Job.root (roots true) 6 true ordinary1).child true
theorem checkJobM6P : Done 16 6 (Job.root (roots true) 6 true ordinary1) :=
  Done.join (x := (Job.root (roots true) 6 true ordinary1)) (by decide +kernel) pM6PzMasterX0 checkJobM6PB3

#print axioms FivePairs.ChartData.checkJobM6P
end FivePairs.ChartData
