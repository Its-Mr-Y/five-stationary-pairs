module

public import JobsP0PG0
public import JobsP0PG1
public import JobsP0PG2
public import JobsP0PG3
public import JobsP0PG4
public import JobsP0PG5
public import JobsP0PG6

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP0P0 := (Job.root (roots false) 0 true ordinary0).child false
private def xpP0PzMasterX00 := xcheckJobP0P0.child false
private def xpP0PzMasterX000 := xpP0PzMasterX00.child false
private def xpP0PzMasterX0000 := xpP0PzMasterX000.child false
private def xpP0PzMasterX00000 := xpP0PzMasterX0000.child false
private def xpP0PzMasterX000000 := xpP0PzMasterX00000.child false
private def xpP0PzMasterX0000000 := xpP0PzMasterX000000.child false
private theorem pP0PzMasterX0000000 : Done 16 0 xpP0PzMasterX0000000 := ⟨by decide +kernel⟩
private def xpP0PzMasterX0000001 := xpP0PzMasterX000000.child true
private def xpP0PzMasterX00000010 := xpP0PzMasterX0000001.child false
private def xpP0PzMasterX000000100 := xpP0PzMasterX00000010.child false
private def xpP0PzMasterX0000001000 := xpP0PzMasterX000000100.child false
private theorem pP0PzMasterX0000001000 : Done 16 0 xpP0PzMasterX0000001000 := ⟨by decide +kernel⟩
private def xpP0PzMasterX0000001001 := xpP0PzMasterX000000100.child true
private def xpP0PzMasterX00000010010 := xpP0PzMasterX0000001001.child false
private def xpP0PzMasterX00000010011 := xpP0PzMasterX0000001001.child true
private theorem pP0PzMasterX0000001001 : Done 16 0 xpP0PzMasterX0000001001 :=
  Done.join (x := xpP0PzMasterX0000001001) (by decide +kernel) checkJobP0PB0 checkJobP0PB1
private theorem pP0PzMasterX000000100 : Done 16 0 xpP0PzMasterX000000100 :=
  Done.join (x := xpP0PzMasterX000000100) (by decide +kernel) pP0PzMasterX0000001000 pP0PzMasterX0000001001
private def xpP0PzMasterX000000101 := xpP0PzMasterX00000010.child true
private theorem pP0PzMasterX00000010 : Done 16 0 xpP0PzMasterX00000010 :=
  Done.join (x := xpP0PzMasterX00000010) (by decide +kernel) pP0PzMasterX000000100 checkJobP0PB2
private def xpP0PzMasterX00000011 := xpP0PzMasterX0000001.child true
private theorem pP0PzMasterX0000001 : Done 16 0 xpP0PzMasterX0000001 :=
  Done.join (x := xpP0PzMasterX0000001) (by decide +kernel) pP0PzMasterX00000010 checkJobP0PB3
private theorem pP0PzMasterX000000 : Done 16 0 xpP0PzMasterX000000 :=
  Done.join (x := xpP0PzMasterX000000) (by decide +kernel) pP0PzMasterX0000000 pP0PzMasterX0000001
private def xpP0PzMasterX000001 := xpP0PzMasterX00000.child true
private theorem pP0PzMasterX000001 : Done 16 0 xpP0PzMasterX000001 := ⟨by decide +kernel⟩
private theorem pP0PzMasterX00000 : Done 16 0 xpP0PzMasterX00000 :=
  Done.join (x := xpP0PzMasterX00000) (by decide +kernel) pP0PzMasterX000000 pP0PzMasterX000001
private def xpP0PzMasterX00001 := xpP0PzMasterX0000.child true
private theorem pP0PzMasterX0000 : Done 16 0 xpP0PzMasterX0000 :=
  Done.join (x := xpP0PzMasterX0000) (by decide +kernel) pP0PzMasterX00000 checkJobP0PB4
private def xpP0PzMasterX0001 := xpP0PzMasterX000.child true
private theorem pP0PzMasterX000 : Done 16 0 xpP0PzMasterX000 :=
  Done.join (x := xpP0PzMasterX000) (by decide +kernel) pP0PzMasterX0000 checkJobP0PB5
private def xpP0PzMasterX001 := xpP0PzMasterX00.child true
private def xpP0PzMasterX0010 := xpP0PzMasterX001.child false
private def xpP0PzMasterX00100 := xpP0PzMasterX0010.child false
private def xpP0PzMasterX001000 := xpP0PzMasterX00100.child false
private def xpP0PzMasterX0010000 := xpP0PzMasterX001000.child false
private theorem pP0PzMasterX0010000 : Done 16 0 xpP0PzMasterX0010000 := ⟨by decide +kernel⟩
private def xpP0PzMasterX0010001 := xpP0PzMasterX001000.child true
private def xpP0PzMasterX00100010 := xpP0PzMasterX0010001.child false
private def xpP0PzMasterX001000100 := xpP0PzMasterX00100010.child false
private def xpP0PzMasterX0010001000 := xpP0PzMasterX001000100.child false
private theorem pP0PzMasterX0010001000 : Done 16 0 xpP0PzMasterX0010001000 := ⟨by decide +kernel⟩
private def xpP0PzMasterX0010001001 := xpP0PzMasterX001000100.child true
private def xpP0PzMasterX00100010010 := xpP0PzMasterX0010001001.child false
private def xpP0PzMasterX00100010011 := xpP0PzMasterX0010001001.child true
private theorem pP0PzMasterX0010001001 : Done 16 0 xpP0PzMasterX0010001001 :=
  Done.join (x := xpP0PzMasterX0010001001) (by decide +kernel) checkJobP0PB6 checkJobP0PB7
private theorem pP0PzMasterX001000100 : Done 16 0 xpP0PzMasterX001000100 :=
  Done.join (x := xpP0PzMasterX001000100) (by decide +kernel) pP0PzMasterX0010001000 pP0PzMasterX0010001001
private def xpP0PzMasterX001000101 := xpP0PzMasterX00100010.child true
private theorem pP0PzMasterX00100010 : Done 16 0 xpP0PzMasterX00100010 :=
  Done.join (x := xpP0PzMasterX00100010) (by decide +kernel) pP0PzMasterX001000100 checkJobP0PB8
private def xpP0PzMasterX00100011 := xpP0PzMasterX0010001.child true
private theorem pP0PzMasterX0010001 : Done 16 0 xpP0PzMasterX0010001 :=
  Done.join (x := xpP0PzMasterX0010001) (by decide +kernel) pP0PzMasterX00100010 checkJobP0PB9
private theorem pP0PzMasterX001000 : Done 16 0 xpP0PzMasterX001000 :=
  Done.join (x := xpP0PzMasterX001000) (by decide +kernel) pP0PzMasterX0010000 pP0PzMasterX0010001
private def xpP0PzMasterX001001 := xpP0PzMasterX00100.child true
private theorem pP0PzMasterX00100 : Done 16 0 xpP0PzMasterX00100 :=
  Done.join (x := xpP0PzMasterX00100) (by decide +kernel) pP0PzMasterX001000 checkJobP0PB10
private def xpP0PzMasterX00101 := xpP0PzMasterX0010.child true
private theorem pP0PzMasterX0010 : Done 16 0 xpP0PzMasterX0010 :=
  Done.join (x := xpP0PzMasterX0010) (by decide +kernel) pP0PzMasterX00100 checkJobP0PB11
private def xpP0PzMasterX0011 := xpP0PzMasterX001.child true
private theorem pP0PzMasterX001 : Done 16 0 xpP0PzMasterX001 :=
  Done.join (x := xpP0PzMasterX001) (by decide +kernel) pP0PzMasterX0010 checkJobP0PB12
private theorem pP0PzMasterX00 : Done 16 0 xpP0PzMasterX00 :=
  Done.join (x := xpP0PzMasterX00) (by decide +kernel) pP0PzMasterX000 pP0PzMasterX001
private def xpP0PzMasterX01 := xcheckJobP0P0.child true
private def xpP0PzMasterX010 := xpP0PzMasterX01.child false
private def xpP0PzMasterX0100 := xpP0PzMasterX010.child false
private theorem pP0PzMasterX0100 : Done 16 0 xpP0PzMasterX0100 := ⟨by decide +kernel⟩
private def xpP0PzMasterX0101 := xpP0PzMasterX010.child true
private def xpP0PzMasterX01010 := xpP0PzMasterX0101.child false
private def xpP0PzMasterX010100 := xpP0PzMasterX01010.child false
private def xpP0PzMasterX010101 := xpP0PzMasterX01010.child true
private theorem pP0PzMasterX01010 : Done 16 0 xpP0PzMasterX01010 :=
  Done.join (x := xpP0PzMasterX01010) (by decide +kernel) checkJobP0PB13 checkJobP0PB14
private def xpP0PzMasterX01011 := xpP0PzMasterX0101.child true
private theorem pP0PzMasterX0101 : Done 16 0 xpP0PzMasterX0101 :=
  Done.join (x := xpP0PzMasterX0101) (by decide +kernel) pP0PzMasterX01010 checkJobP0PB15
private theorem pP0PzMasterX010 : Done 16 0 xpP0PzMasterX010 :=
  Done.join (x := xpP0PzMasterX010) (by decide +kernel) pP0PzMasterX0100 pP0PzMasterX0101
private def xpP0PzMasterX011 := xpP0PzMasterX01.child true
private theorem pP0PzMasterX01 : Done 16 0 xpP0PzMasterX01 :=
  Done.join (x := xpP0PzMasterX01) (by decide +kernel) pP0PzMasterX010 checkJobP0PB16
private theorem pP0PzMasterX0 : Done 16 0 xcheckJobP0P0 :=
  Done.join (x := xcheckJobP0P0) (by decide +kernel) pP0PzMasterX00 pP0PzMasterX01
private def xcheckJobP0P1 := (Job.root (roots false) 0 true ordinary0).child true
private def xpP0PzMasterX10 := xcheckJobP0P1.child false
private def xpP0PzMasterX11 := xcheckJobP0P1.child true
private def xpP0PzMasterX110 := xpP0PzMasterX11.child false
private def xpP0PzMasterX111 := xpP0PzMasterX11.child true
private theorem pP0PzMasterX11 : Done 16 0 xpP0PzMasterX11 :=
  Done.join (x := xpP0PzMasterX11) (by decide +kernel) checkJobP0PB18 checkJobP0PB19
private theorem pP0PzMasterX1 : Done 16 0 xcheckJobP0P1 :=
  Done.join (x := xcheckJobP0P1) (by decide +kernel) checkJobP0PB17 pP0PzMasterX11
theorem checkJobP0P : Done 16 0 (Job.root (roots false) 0 true ordinary0) :=
  Done.join (x := (Job.root (roots false) 0 true ordinary0)) (by decide +kernel) pP0PzMasterX0 pP0PzMasterX1

#print axioms FivePairs.ChartData.checkJobP0P
end FivePairs.ChartData
