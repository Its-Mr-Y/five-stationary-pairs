module

public import JobsP6NG0
public import JobsP6NG1
public import JobsP6NG2
public import JobsP6NG3
public import JobsP6NG4
public import JobsP6NG5
public import JobsP6NG6
public import JobsP6NG7

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP6N0 := (Job.root (roots false) 6 false ordinary0).child false
private def xpP6NzMasterX00 := xcheckJobP6N0.child false
private def xpP6NzMasterX000 := xpP6NzMasterX00.child false
private def xpP6NzMasterX0000 := xpP6NzMasterX000.child false
private def xpP6NzMasterX00000 := xpP6NzMasterX0000.child false
private def xpP6NzMasterX000000 := xpP6NzMasterX00000.child false
private def xpP6NzMasterX0000000 := xpP6NzMasterX000000.child false
private def xpP6NzMasterX0000001 := xpP6NzMasterX000000.child true
private theorem pP6NzMasterX000000 : Done 16 6 xpP6NzMasterX000000 :=
  Done.join (x := xpP6NzMasterX000000) (by decide +kernel) checkJobP6NB0 checkJobP6NB1
private def xpP6NzMasterX000001 := xpP6NzMasterX00000.child true
private theorem pP6NzMasterX00000 : Done 16 6 xpP6NzMasterX00000 :=
  Done.join (x := xpP6NzMasterX00000) (by decide +kernel) pP6NzMasterX000000 checkJobP6NB2
private def xpP6NzMasterX00001 := xpP6NzMasterX0000.child true
private theorem pP6NzMasterX0000 : Done 16 6 xpP6NzMasterX0000 :=
  Done.join (x := xpP6NzMasterX0000) (by decide +kernel) pP6NzMasterX00000 checkJobP6NB3
private def xpP6NzMasterX0001 := xpP6NzMasterX000.child true
private theorem pP6NzMasterX000 : Done 16 6 xpP6NzMasterX000 :=
  Done.join (x := xpP6NzMasterX000) (by decide +kernel) pP6NzMasterX0000 checkJobP6NB4
private def xpP6NzMasterX001 := xpP6NzMasterX00.child true
private def xpP6NzMasterX0010 := xpP6NzMasterX001.child false
private def xpP6NzMasterX00100 := xpP6NzMasterX0010.child false
private def xpP6NzMasterX001000 := xpP6NzMasterX00100.child false
private def xpP6NzMasterX001001 := xpP6NzMasterX00100.child true
private def xpP6NzMasterX0010010 := xpP6NzMasterX001001.child false
private def xpP6NzMasterX00100100 := xpP6NzMasterX0010010.child false
private def xpP6NzMasterX00100101 := xpP6NzMasterX0010010.child true
private theorem pP6NzMasterX0010010 : Done 16 6 xpP6NzMasterX0010010 :=
  Done.join (x := xpP6NzMasterX0010010) (by decide +kernel) checkJobP6NB6 checkJobP6NB7
private def xpP6NzMasterX0010011 := xpP6NzMasterX001001.child true
private theorem pP6NzMasterX001001 : Done 16 6 xpP6NzMasterX001001 :=
  Done.join (x := xpP6NzMasterX001001) (by decide +kernel) pP6NzMasterX0010010 checkJobP6NB8
private theorem pP6NzMasterX00100 : Done 16 6 xpP6NzMasterX00100 :=
  Done.join (x := xpP6NzMasterX00100) (by decide +kernel) checkJobP6NB5 pP6NzMasterX001001
private def xpP6NzMasterX00101 := xpP6NzMasterX0010.child true
private theorem pP6NzMasterX0010 : Done 16 6 xpP6NzMasterX0010 :=
  Done.join (x := xpP6NzMasterX0010) (by decide +kernel) pP6NzMasterX00100 checkJobP6NB9
private def xpP6NzMasterX0011 := xpP6NzMasterX001.child true
private theorem pP6NzMasterX001 : Done 16 6 xpP6NzMasterX001 :=
  Done.join (x := xpP6NzMasterX001) (by decide +kernel) pP6NzMasterX0010 checkJobP6NB10
private theorem pP6NzMasterX00 : Done 16 6 xpP6NzMasterX00 :=
  Done.join (x := xpP6NzMasterX00) (by decide +kernel) pP6NzMasterX000 pP6NzMasterX001
private def xpP6NzMasterX01 := xcheckJobP6N0.child true
private def xpP6NzMasterX010 := xpP6NzMasterX01.child false
private def xpP6NzMasterX011 := xpP6NzMasterX01.child true
private def xpP6NzMasterX0110 := xpP6NzMasterX011.child false
private def xpP6NzMasterX01100 := xpP6NzMasterX0110.child false
private def xpP6NzMasterX011000 := xpP6NzMasterX01100.child false
private def xpP6NzMasterX0110000 := xpP6NzMasterX011000.child false
private def xpP6NzMasterX01100000 := xpP6NzMasterX0110000.child false
private def xpP6NzMasterX011000000 := xpP6NzMasterX01100000.child false
private def xpP6NzMasterX0110000000 := xpP6NzMasterX011000000.child false
private def xpP6NzMasterX0110000001 := xpP6NzMasterX011000000.child true
private theorem pP6NzMasterX011000000 : Done 16 6 xpP6NzMasterX011000000 :=
  Done.join (x := xpP6NzMasterX011000000) (by decide +kernel) checkJobP6NB12 checkJobP6NB13
private def xpP6NzMasterX011000001 := xpP6NzMasterX01100000.child true
private theorem pP6NzMasterX01100000 : Done 16 6 xpP6NzMasterX01100000 :=
  Done.join (x := xpP6NzMasterX01100000) (by decide +kernel) pP6NzMasterX011000000 checkJobP6NB14
private def xpP6NzMasterX01100001 := xpP6NzMasterX0110000.child true
private theorem pP6NzMasterX0110000 : Done 16 6 xpP6NzMasterX0110000 :=
  Done.join (x := xpP6NzMasterX0110000) (by decide +kernel) pP6NzMasterX01100000 checkJobP6NB15
private def xpP6NzMasterX0110001 := xpP6NzMasterX011000.child true
private theorem pP6NzMasterX011000 : Done 16 6 xpP6NzMasterX011000 :=
  Done.join (x := xpP6NzMasterX011000) (by decide +kernel) pP6NzMasterX0110000 checkJobP6NB16
private def xpP6NzMasterX011001 := xpP6NzMasterX01100.child true
private theorem pP6NzMasterX01100 : Done 16 6 xpP6NzMasterX01100 :=
  Done.join (x := xpP6NzMasterX01100) (by decide +kernel) pP6NzMasterX011000 checkJobP6NB17
private def xpP6NzMasterX01101 := xpP6NzMasterX0110.child true
private theorem pP6NzMasterX0110 : Done 16 6 xpP6NzMasterX0110 :=
  Done.join (x := xpP6NzMasterX0110) (by decide +kernel) pP6NzMasterX01100 checkJobP6NB18
private def xpP6NzMasterX0111 := xpP6NzMasterX011.child true
private theorem pP6NzMasterX011 : Done 16 6 xpP6NzMasterX011 :=
  Done.join (x := xpP6NzMasterX011) (by decide +kernel) pP6NzMasterX0110 checkJobP6NB19
private theorem pP6NzMasterX01 : Done 16 6 xpP6NzMasterX01 :=
  Done.join (x := xpP6NzMasterX01) (by decide +kernel) checkJobP6NB11 pP6NzMasterX011
private theorem pP6NzMasterX0 : Done 16 6 xcheckJobP6N0 :=
  Done.join (x := xcheckJobP6N0) (by decide +kernel) pP6NzMasterX00 pP6NzMasterX01
private def xcheckJobP6N1 := (Job.root (roots false) 6 false ordinary0).child true
theorem checkJobP6N : Done 16 6 (Job.root (roots false) 6 false ordinary0) :=
  Done.join (x := (Job.root (roots false) 6 false ordinary0)) (by decide +kernel) pP6NzMasterX0 checkJobP6NB20

#print axioms FivePairs.ChartData.checkJobP6N
end FivePairs.ChartData
