module

public import JobsP0NG0
public import JobsP0NG1
public import JobsP0NG2
public import JobsP0NG3
public import JobsP0NG4
public import JobsP0NG5
public import JobsP0NG6

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP0N0 := (Job.root (roots false) 0 false ordinary0).child false
private def xpP0NzMasterX00 := xcheckJobP0N0.child false
private def xpP0NzMasterX000 := xpP0NzMasterX00.child false
private def xpP0NzMasterX0000 := xpP0NzMasterX000.child false
private def xpP0NzMasterX00000 := xpP0NzMasterX0000.child false
private def xpP0NzMasterX000000 := xpP0NzMasterX00000.child false
private def xpP0NzMasterX0000000 := xpP0NzMasterX000000.child false
private theorem pP0NzMasterX0000000 : Done 16 0 xpP0NzMasterX0000000 := ⟨by decide +kernel⟩
private def xpP0NzMasterX0000001 := xpP0NzMasterX000000.child true
private def xpP0NzMasterX00000010 := xpP0NzMasterX0000001.child false
private def xpP0NzMasterX000000100 := xpP0NzMasterX00000010.child false
private def xpP0NzMasterX0000001000 := xpP0NzMasterX000000100.child false
private theorem pP0NzMasterX0000001000 : Done 16 0 xpP0NzMasterX0000001000 := ⟨by decide +kernel⟩
private def xpP0NzMasterX0000001001 := xpP0NzMasterX000000100.child true
private def xpP0NzMasterX00000010010 := xpP0NzMasterX0000001001.child false
private def xpP0NzMasterX00000010011 := xpP0NzMasterX0000001001.child true
private theorem pP0NzMasterX0000001001 : Done 16 0 xpP0NzMasterX0000001001 :=
  Done.join (x := xpP0NzMasterX0000001001) (by decide +kernel) checkJobP0NB0 checkJobP0NB1
private theorem pP0NzMasterX000000100 : Done 16 0 xpP0NzMasterX000000100 :=
  Done.join (x := xpP0NzMasterX000000100) (by decide +kernel) pP0NzMasterX0000001000 pP0NzMasterX0000001001
private def xpP0NzMasterX000000101 := xpP0NzMasterX00000010.child true
private theorem pP0NzMasterX00000010 : Done 16 0 xpP0NzMasterX00000010 :=
  Done.join (x := xpP0NzMasterX00000010) (by decide +kernel) pP0NzMasterX000000100 checkJobP0NB2
private def xpP0NzMasterX00000011 := xpP0NzMasterX0000001.child true
private theorem pP0NzMasterX0000001 : Done 16 0 xpP0NzMasterX0000001 :=
  Done.join (x := xpP0NzMasterX0000001) (by decide +kernel) pP0NzMasterX00000010 checkJobP0NB3
private theorem pP0NzMasterX000000 : Done 16 0 xpP0NzMasterX000000 :=
  Done.join (x := xpP0NzMasterX000000) (by decide +kernel) pP0NzMasterX0000000 pP0NzMasterX0000001
private def xpP0NzMasterX000001 := xpP0NzMasterX00000.child true
private theorem pP0NzMasterX000001 : Done 16 0 xpP0NzMasterX000001 := ⟨by decide +kernel⟩
private theorem pP0NzMasterX00000 : Done 16 0 xpP0NzMasterX00000 :=
  Done.join (x := xpP0NzMasterX00000) (by decide +kernel) pP0NzMasterX000000 pP0NzMasterX000001
private def xpP0NzMasterX00001 := xpP0NzMasterX0000.child true
private theorem pP0NzMasterX0000 : Done 16 0 xpP0NzMasterX0000 :=
  Done.join (x := xpP0NzMasterX0000) (by decide +kernel) pP0NzMasterX00000 checkJobP0NB4
private def xpP0NzMasterX0001 := xpP0NzMasterX000.child true
private theorem pP0NzMasterX000 : Done 16 0 xpP0NzMasterX000 :=
  Done.join (x := xpP0NzMasterX000) (by decide +kernel) pP0NzMasterX0000 checkJobP0NB5
private def xpP0NzMasterX001 := xpP0NzMasterX00.child true
private def xpP0NzMasterX0010 := xpP0NzMasterX001.child false
private def xpP0NzMasterX00100 := xpP0NzMasterX0010.child false
private def xpP0NzMasterX001000 := xpP0NzMasterX00100.child false
private def xpP0NzMasterX0010000 := xpP0NzMasterX001000.child false
private theorem pP0NzMasterX0010000 : Done 16 0 xpP0NzMasterX0010000 := ⟨by decide +kernel⟩
private def xpP0NzMasterX0010001 := xpP0NzMasterX001000.child true
private def xpP0NzMasterX00100010 := xpP0NzMasterX0010001.child false
private def xpP0NzMasterX001000100 := xpP0NzMasterX00100010.child false
private def xpP0NzMasterX0010001000 := xpP0NzMasterX001000100.child false
private theorem pP0NzMasterX0010001000 : Done 16 0 xpP0NzMasterX0010001000 := ⟨by decide +kernel⟩
private def xpP0NzMasterX0010001001 := xpP0NzMasterX001000100.child true
private def xpP0NzMasterX00100010010 := xpP0NzMasterX0010001001.child false
private def xpP0NzMasterX00100010011 := xpP0NzMasterX0010001001.child true
private theorem pP0NzMasterX0010001001 : Done 16 0 xpP0NzMasterX0010001001 :=
  Done.join (x := xpP0NzMasterX0010001001) (by decide +kernel) checkJobP0NB6 checkJobP0NB7
private theorem pP0NzMasterX001000100 : Done 16 0 xpP0NzMasterX001000100 :=
  Done.join (x := xpP0NzMasterX001000100) (by decide +kernel) pP0NzMasterX0010001000 pP0NzMasterX0010001001
private def xpP0NzMasterX001000101 := xpP0NzMasterX00100010.child true
private theorem pP0NzMasterX00100010 : Done 16 0 xpP0NzMasterX00100010 :=
  Done.join (x := xpP0NzMasterX00100010) (by decide +kernel) pP0NzMasterX001000100 checkJobP0NB8
private def xpP0NzMasterX00100011 := xpP0NzMasterX0010001.child true
private theorem pP0NzMasterX0010001 : Done 16 0 xpP0NzMasterX0010001 :=
  Done.join (x := xpP0NzMasterX0010001) (by decide +kernel) pP0NzMasterX00100010 checkJobP0NB9
private theorem pP0NzMasterX001000 : Done 16 0 xpP0NzMasterX001000 :=
  Done.join (x := xpP0NzMasterX001000) (by decide +kernel) pP0NzMasterX0010000 pP0NzMasterX0010001
private def xpP0NzMasterX001001 := xpP0NzMasterX00100.child true
private theorem pP0NzMasterX00100 : Done 16 0 xpP0NzMasterX00100 :=
  Done.join (x := xpP0NzMasterX00100) (by decide +kernel) pP0NzMasterX001000 checkJobP0NB10
private def xpP0NzMasterX00101 := xpP0NzMasterX0010.child true
private theorem pP0NzMasterX0010 : Done 16 0 xpP0NzMasterX0010 :=
  Done.join (x := xpP0NzMasterX0010) (by decide +kernel) pP0NzMasterX00100 checkJobP0NB11
private def xpP0NzMasterX0011 := xpP0NzMasterX001.child true
private theorem pP0NzMasterX001 : Done 16 0 xpP0NzMasterX001 :=
  Done.join (x := xpP0NzMasterX001) (by decide +kernel) pP0NzMasterX0010 checkJobP0NB12
private theorem pP0NzMasterX00 : Done 16 0 xpP0NzMasterX00 :=
  Done.join (x := xpP0NzMasterX00) (by decide +kernel) pP0NzMasterX000 pP0NzMasterX001
private def xpP0NzMasterX01 := xcheckJobP0N0.child true
private def xpP0NzMasterX010 := xpP0NzMasterX01.child false
private def xpP0NzMasterX0100 := xpP0NzMasterX010.child false
private theorem pP0NzMasterX0100 : Done 16 0 xpP0NzMasterX0100 := ⟨by decide +kernel⟩
private def xpP0NzMasterX0101 := xpP0NzMasterX010.child true
private def xpP0NzMasterX01010 := xpP0NzMasterX0101.child false
private def xpP0NzMasterX010100 := xpP0NzMasterX01010.child false
private def xpP0NzMasterX010101 := xpP0NzMasterX01010.child true
private theorem pP0NzMasterX01010 : Done 16 0 xpP0NzMasterX01010 :=
  Done.join (x := xpP0NzMasterX01010) (by decide +kernel) checkJobP0NB13 checkJobP0NB14
private def xpP0NzMasterX01011 := xpP0NzMasterX0101.child true
private theorem pP0NzMasterX0101 : Done 16 0 xpP0NzMasterX0101 :=
  Done.join (x := xpP0NzMasterX0101) (by decide +kernel) pP0NzMasterX01010 checkJobP0NB15
private theorem pP0NzMasterX010 : Done 16 0 xpP0NzMasterX010 :=
  Done.join (x := xpP0NzMasterX010) (by decide +kernel) pP0NzMasterX0100 pP0NzMasterX0101
private def xpP0NzMasterX011 := xpP0NzMasterX01.child true
private theorem pP0NzMasterX01 : Done 16 0 xpP0NzMasterX01 :=
  Done.join (x := xpP0NzMasterX01) (by decide +kernel) pP0NzMasterX010 checkJobP0NB16
private theorem pP0NzMasterX0 : Done 16 0 xcheckJobP0N0 :=
  Done.join (x := xcheckJobP0N0) (by decide +kernel) pP0NzMasterX00 pP0NzMasterX01
private def xcheckJobP0N1 := (Job.root (roots false) 0 false ordinary0).child true
private def xpP0NzMasterX10 := xcheckJobP0N1.child false
private def xpP0NzMasterX11 := xcheckJobP0N1.child true
private theorem pP0NzMasterX1 : Done 16 0 xcheckJobP0N1 :=
  Done.join (x := xcheckJobP0N1) (by decide +kernel) checkJobP0NB17 checkJobP0NB18
theorem checkJobP0N : Done 16 0 (Job.root (roots false) 0 false ordinary0) :=
  Done.join (x := (Job.root (roots false) 0 false ordinary0)) (by decide +kernel) pP0NzMasterX0 pP0NzMasterX1

#print axioms FivePairs.ChartData.checkJobP0N
end FivePairs.ChartData
