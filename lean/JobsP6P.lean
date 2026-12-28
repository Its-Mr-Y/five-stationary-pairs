module

public import JobsP6PG0
public import JobsP6PG1
public import JobsP6PG2
public import JobsP6PG3
public import JobsP6PG4
public import JobsP6PG5
public import JobsP6PG6
public import JobsP6PG7

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP6P0 := (Job.root (roots false) 6 true ordinary0).child false
private def xpP6PzMasterX00 := xcheckJobP6P0.child false
private def xpP6PzMasterX000 := xpP6PzMasterX00.child false
private def xpP6PzMasterX0000 := xpP6PzMasterX000.child false
private def xpP6PzMasterX00000 := xpP6PzMasterX0000.child false
private def xpP6PzMasterX000000 := xpP6PzMasterX00000.child false
private def xpP6PzMasterX0000000 := xpP6PzMasterX000000.child false
private def xpP6PzMasterX0000001 := xpP6PzMasterX000000.child true
private theorem pP6PzMasterX000000 : Done 16 6 xpP6PzMasterX000000 :=
  Done.join (x := xpP6PzMasterX000000) (by decide +kernel) checkJobP6PB0 checkJobP6PB1
private def xpP6PzMasterX000001 := xpP6PzMasterX00000.child true
private theorem pP6PzMasterX00000 : Done 16 6 xpP6PzMasterX00000 :=
  Done.join (x := xpP6PzMasterX00000) (by decide +kernel) pP6PzMasterX000000 checkJobP6PB2
private def xpP6PzMasterX00001 := xpP6PzMasterX0000.child true
private theorem pP6PzMasterX0000 : Done 16 6 xpP6PzMasterX0000 :=
  Done.join (x := xpP6PzMasterX0000) (by decide +kernel) pP6PzMasterX00000 checkJobP6PB3
private def xpP6PzMasterX0001 := xpP6PzMasterX000.child true
private theorem pP6PzMasterX000 : Done 16 6 xpP6PzMasterX000 :=
  Done.join (x := xpP6PzMasterX000) (by decide +kernel) pP6PzMasterX0000 checkJobP6PB4
private def xpP6PzMasterX001 := xpP6PzMasterX00.child true
private def xpP6PzMasterX0010 := xpP6PzMasterX001.child false
private def xpP6PzMasterX00100 := xpP6PzMasterX0010.child false
private def xpP6PzMasterX001000 := xpP6PzMasterX00100.child false
private def xpP6PzMasterX001001 := xpP6PzMasterX00100.child true
private def xpP6PzMasterX0010010 := xpP6PzMasterX001001.child false
private def xpP6PzMasterX00100100 := xpP6PzMasterX0010010.child false
private def xpP6PzMasterX00100101 := xpP6PzMasterX0010010.child true
private theorem pP6PzMasterX0010010 : Done 16 6 xpP6PzMasterX0010010 :=
  Done.join (x := xpP6PzMasterX0010010) (by decide +kernel) checkJobP6PB6 checkJobP6PB7
private def xpP6PzMasterX0010011 := xpP6PzMasterX001001.child true
private theorem pP6PzMasterX001001 : Done 16 6 xpP6PzMasterX001001 :=
  Done.join (x := xpP6PzMasterX001001) (by decide +kernel) pP6PzMasterX0010010 checkJobP6PB8
private theorem pP6PzMasterX00100 : Done 16 6 xpP6PzMasterX00100 :=
  Done.join (x := xpP6PzMasterX00100) (by decide +kernel) checkJobP6PB5 pP6PzMasterX001001
private def xpP6PzMasterX00101 := xpP6PzMasterX0010.child true
private theorem pP6PzMasterX0010 : Done 16 6 xpP6PzMasterX0010 :=
  Done.join (x := xpP6PzMasterX0010) (by decide +kernel) pP6PzMasterX00100 checkJobP6PB9
private def xpP6PzMasterX0011 := xpP6PzMasterX001.child true
private theorem pP6PzMasterX001 : Done 16 6 xpP6PzMasterX001 :=
  Done.join (x := xpP6PzMasterX001) (by decide +kernel) pP6PzMasterX0010 checkJobP6PB10
private theorem pP6PzMasterX00 : Done 16 6 xpP6PzMasterX00 :=
  Done.join (x := xpP6PzMasterX00) (by decide +kernel) pP6PzMasterX000 pP6PzMasterX001
private def xpP6PzMasterX01 := xcheckJobP6P0.child true
private def xpP6PzMasterX010 := xpP6PzMasterX01.child false
private def xpP6PzMasterX011 := xpP6PzMasterX01.child true
private def xpP6PzMasterX0110 := xpP6PzMasterX011.child false
private def xpP6PzMasterX01100 := xpP6PzMasterX0110.child false
private def xpP6PzMasterX011000 := xpP6PzMasterX01100.child false
private def xpP6PzMasterX0110000 := xpP6PzMasterX011000.child false
private def xpP6PzMasterX01100000 := xpP6PzMasterX0110000.child false
private def xpP6PzMasterX011000000 := xpP6PzMasterX01100000.child false
private def xpP6PzMasterX0110000000 := xpP6PzMasterX011000000.child false
private def xpP6PzMasterX0110000001 := xpP6PzMasterX011000000.child true
private theorem pP6PzMasterX011000000 : Done 16 6 xpP6PzMasterX011000000 :=
  Done.join (x := xpP6PzMasterX011000000) (by decide +kernel) checkJobP6PB12 checkJobP6PB13
private def xpP6PzMasterX011000001 := xpP6PzMasterX01100000.child true
private theorem pP6PzMasterX01100000 : Done 16 6 xpP6PzMasterX01100000 :=
  Done.join (x := xpP6PzMasterX01100000) (by decide +kernel) pP6PzMasterX011000000 checkJobP6PB14
private def xpP6PzMasterX01100001 := xpP6PzMasterX0110000.child true
private theorem pP6PzMasterX0110000 : Done 16 6 xpP6PzMasterX0110000 :=
  Done.join (x := xpP6PzMasterX0110000) (by decide +kernel) pP6PzMasterX01100000 checkJobP6PB15
private def xpP6PzMasterX0110001 := xpP6PzMasterX011000.child true
private theorem pP6PzMasterX011000 : Done 16 6 xpP6PzMasterX011000 :=
  Done.join (x := xpP6PzMasterX011000) (by decide +kernel) pP6PzMasterX0110000 checkJobP6PB16
private def xpP6PzMasterX011001 := xpP6PzMasterX01100.child true
private theorem pP6PzMasterX01100 : Done 16 6 xpP6PzMasterX01100 :=
  Done.join (x := xpP6PzMasterX01100) (by decide +kernel) pP6PzMasterX011000 checkJobP6PB17
private def xpP6PzMasterX01101 := xpP6PzMasterX0110.child true
private theorem pP6PzMasterX0110 : Done 16 6 xpP6PzMasterX0110 :=
  Done.join (x := xpP6PzMasterX0110) (by decide +kernel) pP6PzMasterX01100 checkJobP6PB18
private def xpP6PzMasterX0111 := xpP6PzMasterX011.child true
private theorem pP6PzMasterX011 : Done 16 6 xpP6PzMasterX011 :=
  Done.join (x := xpP6PzMasterX011) (by decide +kernel) pP6PzMasterX0110 checkJobP6PB19
private theorem pP6PzMasterX01 : Done 16 6 xpP6PzMasterX01 :=
  Done.join (x := xpP6PzMasterX01) (by decide +kernel) checkJobP6PB11 pP6PzMasterX011
private theorem pP6PzMasterX0 : Done 16 6 xcheckJobP6P0 :=
  Done.join (x := xcheckJobP6P0) (by decide +kernel) pP6PzMasterX00 pP6PzMasterX01
private def xcheckJobP6P1 := (Job.root (roots false) 6 true ordinary0).child true
theorem checkJobP6P : Done 16 6 (Job.root (roots false) 6 true ordinary0) :=
  Done.join (x := (Job.root (roots false) 6 true ordinary0)) (by decide +kernel) pP6PzMasterX0 checkJobP6PB20

#print axioms FivePairs.ChartData.checkJobP6P
end FivePairs.ChartData
