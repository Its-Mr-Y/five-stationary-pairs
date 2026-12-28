module

public import JobsM1PG0
public import JobsM1PG1
public import JobsM1PG2
public import JobsM1PG3
public import JobsM1PG4
public import JobsM1PG5
public import JobsM1PG6
public import JobsM1PG7
public import JobsM1PG8
public import JobsM1PG9
public import JobsM1PG10
public import JobsM1PG11
public import JobsM1PG12

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM1P0 := (Job.root (roots true) 1 true ordinary1).child false
private def xpM1PzMasterX00 := xcheckJobM1P0.child false
private def xpM1PzMasterX000 := xpM1PzMasterX00.child false
private def xpM1PzMasterX0000 := xpM1PzMasterX000.child false
private def xpM1PzMasterX00000 := xpM1PzMasterX0000.child false
private def xpM1PzMasterX000000 := xpM1PzMasterX00000.child false
private def xpM1PzMasterX0000000 := xpM1PzMasterX000000.child false
private def xpM1PzMasterX0000001 := xpM1PzMasterX000000.child true
private def xpM1PzMasterX00000010 := xpM1PzMasterX0000001.child false
private def xpM1PzMasterX000000100 := xpM1PzMasterX00000010.child false
private def xpM1PzMasterX0000001000 := xpM1PzMasterX000000100.child false
private def xpM1PzMasterX00000010000 := xpM1PzMasterX0000001000.child false
private def xpM1PzMasterX00000010001 := xpM1PzMasterX0000001000.child true
private theorem pM1PzMasterX0000001000 : Done 16 1 xpM1PzMasterX0000001000 :=
  Done.join (x := xpM1PzMasterX0000001000) (by decide +kernel) checkJobM1PB1 checkJobM1PB2
private def xpM1PzMasterX0000001001 := xpM1PzMasterX000000100.child true
private theorem pM1PzMasterX000000100 : Done 16 1 xpM1PzMasterX000000100 :=
  Done.join (x := xpM1PzMasterX000000100) (by decide +kernel) pM1PzMasterX0000001000 checkJobM1PB3
private def xpM1PzMasterX000000101 := xpM1PzMasterX00000010.child true
private theorem pM1PzMasterX00000010 : Done 16 1 xpM1PzMasterX00000010 :=
  Done.join (x := xpM1PzMasterX00000010) (by decide +kernel) pM1PzMasterX000000100 checkJobM1PB4
private def xpM1PzMasterX00000011 := xpM1PzMasterX0000001.child true
private theorem pM1PzMasterX0000001 : Done 16 1 xpM1PzMasterX0000001 :=
  Done.join (x := xpM1PzMasterX0000001) (by decide +kernel) pM1PzMasterX00000010 checkJobM1PB5
private theorem pM1PzMasterX000000 : Done 16 1 xpM1PzMasterX000000 :=
  Done.join (x := xpM1PzMasterX000000) (by decide +kernel) checkJobM1PB0 pM1PzMasterX0000001
private def xpM1PzMasterX000001 := xpM1PzMasterX00000.child true
private theorem pM1PzMasterX000001 : Done 16 1 xpM1PzMasterX000001 := ⟨by decide +kernel⟩
private theorem pM1PzMasterX00000 : Done 16 1 xpM1PzMasterX00000 :=
  Done.join (x := xpM1PzMasterX00000) (by decide +kernel) pM1PzMasterX000000 pM1PzMasterX000001
private def xpM1PzMasterX00001 := xpM1PzMasterX0000.child true
private theorem pM1PzMasterX0000 : Done 16 1 xpM1PzMasterX0000 :=
  Done.join (x := xpM1PzMasterX0000) (by decide +kernel) pM1PzMasterX00000 checkJobM1PB6
private def xpM1PzMasterX0001 := xpM1PzMasterX000.child true
private theorem pM1PzMasterX0001 : Done 16 1 xpM1PzMasterX0001 := ⟨by decide +kernel⟩
private theorem pM1PzMasterX000 : Done 16 1 xpM1PzMasterX000 :=
  Done.join (x := xpM1PzMasterX000) (by decide +kernel) pM1PzMasterX0000 pM1PzMasterX0001
private def xpM1PzMasterX001 := xpM1PzMasterX00.child true
private def xpM1PzMasterX0010 := xpM1PzMasterX001.child false
private def xpM1PzMasterX00100 := xpM1PzMasterX0010.child false
private def xpM1PzMasterX001000 := xpM1PzMasterX00100.child false
private def xpM1PzMasterX0010000 := xpM1PzMasterX001000.child false
private def xpM1PzMasterX0010001 := xpM1PzMasterX001000.child true
private theorem pM1PzMasterX001000 : Done 16 1 xpM1PzMasterX001000 :=
  Done.join (x := xpM1PzMasterX001000) (by decide +kernel) checkJobM1PB7 checkJobM1PB8
private def xpM1PzMasterX001001 := xpM1PzMasterX00100.child true
private theorem pM1PzMasterX00100 : Done 16 1 xpM1PzMasterX00100 :=
  Done.join (x := xpM1PzMasterX00100) (by decide +kernel) pM1PzMasterX001000 checkJobM1PB9
private def xpM1PzMasterX00101 := xpM1PzMasterX0010.child true
private def xpM1PzMasterX001010 := xpM1PzMasterX00101.child false
private def xpM1PzMasterX001011 := xpM1PzMasterX00101.child true
private theorem pM1PzMasterX00101 : Done 16 1 xpM1PzMasterX00101 :=
  Done.join (x := xpM1PzMasterX00101) (by decide +kernel) checkJobM1PB10 checkJobM1PB11
private theorem pM1PzMasterX0010 : Done 16 1 xpM1PzMasterX0010 :=
  Done.join (x := xpM1PzMasterX0010) (by decide +kernel) pM1PzMasterX00100 pM1PzMasterX00101
private def xpM1PzMasterX0011 := xpM1PzMasterX001.child true
private theorem pM1PzMasterX0011 : Done 16 1 xpM1PzMasterX0011 := ⟨by decide +kernel⟩
private theorem pM1PzMasterX001 : Done 16 1 xpM1PzMasterX001 :=
  Done.join (x := xpM1PzMasterX001) (by decide +kernel) pM1PzMasterX0010 pM1PzMasterX0011
private theorem pM1PzMasterX00 : Done 16 1 xpM1PzMasterX00 :=
  Done.join (x := xpM1PzMasterX00) (by decide +kernel) pM1PzMasterX000 pM1PzMasterX001
private def xpM1PzMasterX01 := xcheckJobM1P0.child true
private def xpM1PzMasterX010 := xpM1PzMasterX01.child false
private def xpM1PzMasterX0100 := xpM1PzMasterX010.child false
private def xpM1PzMasterX0101 := xpM1PzMasterX010.child true
private def xpM1PzMasterX01010 := xpM1PzMasterX0101.child false
private def xpM1PzMasterX01011 := xpM1PzMasterX0101.child true
private theorem pM1PzMasterX0101 : Done 16 1 xpM1PzMasterX0101 :=
  Done.join (x := xpM1PzMasterX0101) (by decide +kernel) checkJobM1PB13 checkJobM1PB14
private theorem pM1PzMasterX010 : Done 16 1 xpM1PzMasterX010 :=
  Done.join (x := xpM1PzMasterX010) (by decide +kernel) checkJobM1PB12 pM1PzMasterX0101
private def xpM1PzMasterX011 := xpM1PzMasterX01.child true
private theorem pM1PzMasterX01 : Done 16 1 xpM1PzMasterX01 :=
  Done.join (x := xpM1PzMasterX01) (by decide +kernel) pM1PzMasterX010 checkJobM1PB15
private theorem pM1PzMasterX0 : Done 16 1 xcheckJobM1P0 :=
  Done.join (x := xcheckJobM1P0) (by decide +kernel) pM1PzMasterX00 pM1PzMasterX01
private def xcheckJobM1P1 := (Job.root (roots true) 1 true ordinary1).child true
private def xpM1PzMasterX10 := xcheckJobM1P1.child false
private def xpM1PzMasterX11 := xcheckJobM1P1.child true
private def xpM1PzMasterX110 := xpM1PzMasterX11.child false
private def xpM1PzMasterX111 := xpM1PzMasterX11.child true
private def xpM1PzMasterX1110 := xpM1PzMasterX111.child false
private def xpM1PzMasterX1111 := xpM1PzMasterX111.child true
private def xpM1PzMasterX11110 := xpM1PzMasterX1111.child false
private def xpM1PzMasterX11111 := xpM1PzMasterX1111.child true
private def xpM1PzMasterX111110 := xpM1PzMasterX11111.child false
private def xpM1PzMasterX111111 := xpM1PzMasterX11111.child true
private def xpM1PzMasterX1111110 := xpM1PzMasterX111111.child false
private theorem pM1PzMasterX1111110 : Done 16 1 xpM1PzMasterX1111110 := ⟨by decide +kernel⟩
private def xpM1PzMasterX1111111 := xpM1PzMasterX111111.child true
private def xpM1PzMasterX11111110 := xpM1PzMasterX1111111.child false
private def xpM1PzMasterX11111111 := xpM1PzMasterX1111111.child true
private def xpM1PzMasterX111111110 := xpM1PzMasterX11111111.child false
private theorem pM1PzMasterX111111110 : Done 16 1 xpM1PzMasterX111111110 := ⟨by decide +kernel⟩
private def xpM1PzMasterX111111111 := xpM1PzMasterX11111111.child true
private def xpM1PzMasterX1111111110 := xpM1PzMasterX111111111.child false
private def xpM1PzMasterX11111111100 := xpM1PzMasterX1111111110.child false
private def xpM1PzMasterX11111111101 := xpM1PzMasterX1111111110.child true
private def xpM1PzMasterX111111111010 := xpM1PzMasterX11111111101.child false
private theorem pM1PzMasterX111111111010 : Done 16 1 xpM1PzMasterX111111111010 := ⟨by decide +kernel⟩
private def xpM1PzMasterX111111111011 := xpM1PzMasterX11111111101.child true
private def xpM1PzMasterX1111111110110 := xpM1PzMasterX111111111011.child false
private def xpM1PzMasterX1111111110111 := xpM1PzMasterX111111111011.child true
private def xpM1PzMasterX11111111101110 := xpM1PzMasterX1111111110111.child false
private def xpM1PzMasterX11111111101111 := xpM1PzMasterX1111111110111.child true
private def xpM1PzMasterX111111111011110 := xpM1PzMasterX11111111101111.child false
private def xpM1PzMasterX111111111011111 := xpM1PzMasterX11111111101111.child true
private theorem pM1PzMasterX11111111101111 : Done 16 1 xpM1PzMasterX11111111101111 :=
  Done.join (x := xpM1PzMasterX11111111101111) (by decide +kernel) checkJobM1PB25 checkJobM1PB26
private theorem pM1PzMasterX1111111110111 : Done 16 1 xpM1PzMasterX1111111110111 :=
  Done.join (x := xpM1PzMasterX1111111110111) (by decide +kernel) checkJobM1PB24 pM1PzMasterX11111111101111
private theorem pM1PzMasterX111111111011 : Done 16 1 xpM1PzMasterX111111111011 :=
  Done.join (x := xpM1PzMasterX111111111011) (by decide +kernel) checkJobM1PB23 pM1PzMasterX1111111110111
private theorem pM1PzMasterX11111111101 : Done 16 1 xpM1PzMasterX11111111101 :=
  Done.join (x := xpM1PzMasterX11111111101) (by decide +kernel) pM1PzMasterX111111111010 pM1PzMasterX111111111011
private theorem pM1PzMasterX1111111110 : Done 16 1 xpM1PzMasterX1111111110 :=
  Done.join (x := xpM1PzMasterX1111111110) (by decide +kernel) checkJobM1PB22 pM1PzMasterX11111111101
private def xpM1PzMasterX1111111111 := xpM1PzMasterX111111111.child true
private def xpM1PzMasterX11111111110 := xpM1PzMasterX1111111111.child false
private def xpM1PzMasterX11111111111 := xpM1PzMasterX1111111111.child true
private def xpM1PzMasterX111111111110 := xpM1PzMasterX11111111111.child false
private theorem pM1PzMasterX111111111110 : Done 16 1 xpM1PzMasterX111111111110 := ⟨by decide +kernel⟩
private def xpM1PzMasterX111111111111 := xpM1PzMasterX11111111111.child true
private def xpM1PzMasterX1111111111110 := xpM1PzMasterX111111111111.child false
private def xpM1PzMasterX1111111111111 := xpM1PzMasterX111111111111.child true
private def xpM1PzMasterX11111111111110 := xpM1PzMasterX1111111111111.child false
private theorem pM1PzMasterX11111111111110 : Done 16 1 xpM1PzMasterX11111111111110 := ⟨by decide +kernel⟩
private def xpM1PzMasterX11111111111111 := xpM1PzMasterX1111111111111.child true
private def xpM1PzMasterX111111111111110 := xpM1PzMasterX11111111111111.child false
private def xpM1PzMasterX111111111111111 := xpM1PzMasterX11111111111111.child true
private theorem pM1PzMasterX11111111111111 : Done 16 1 xpM1PzMasterX11111111111111 :=
  Done.join (x := xpM1PzMasterX11111111111111) (by decide +kernel) checkJobM1PB29 checkJobM1PB30
private theorem pM1PzMasterX1111111111111 : Done 16 1 xpM1PzMasterX1111111111111 :=
  Done.join (x := xpM1PzMasterX1111111111111) (by decide +kernel) pM1PzMasterX11111111111110 pM1PzMasterX11111111111111
private theorem pM1PzMasterX111111111111 : Done 16 1 xpM1PzMasterX111111111111 :=
  Done.join (x := xpM1PzMasterX111111111111) (by decide +kernel) checkJobM1PB28 pM1PzMasterX1111111111111
private theorem pM1PzMasterX11111111111 : Done 16 1 xpM1PzMasterX11111111111 :=
  Done.join (x := xpM1PzMasterX11111111111) (by decide +kernel) pM1PzMasterX111111111110 pM1PzMasterX111111111111
private theorem pM1PzMasterX1111111111 : Done 16 1 xpM1PzMasterX1111111111 :=
  Done.join (x := xpM1PzMasterX1111111111) (by decide +kernel) checkJobM1PB27 pM1PzMasterX11111111111
private theorem pM1PzMasterX111111111 : Done 16 1 xpM1PzMasterX111111111 :=
  Done.join (x := xpM1PzMasterX111111111) (by decide +kernel) pM1PzMasterX1111111110 pM1PzMasterX1111111111
private theorem pM1PzMasterX11111111 : Done 16 1 xpM1PzMasterX11111111 :=
  Done.join (x := xpM1PzMasterX11111111) (by decide +kernel) pM1PzMasterX111111110 pM1PzMasterX111111111
private theorem pM1PzMasterX1111111 : Done 16 1 xpM1PzMasterX1111111 :=
  Done.join (x := xpM1PzMasterX1111111) (by decide +kernel) checkJobM1PB21 pM1PzMasterX11111111
private theorem pM1PzMasterX111111 : Done 16 1 xpM1PzMasterX111111 :=
  Done.join (x := xpM1PzMasterX111111) (by decide +kernel) pM1PzMasterX1111110 pM1PzMasterX1111111
private theorem pM1PzMasterX11111 : Done 16 1 xpM1PzMasterX11111 :=
  Done.join (x := xpM1PzMasterX11111) (by decide +kernel) checkJobM1PB20 pM1PzMasterX111111
private theorem pM1PzMasterX1111 : Done 16 1 xpM1PzMasterX1111 :=
  Done.join (x := xpM1PzMasterX1111) (by decide +kernel) checkJobM1PB19 pM1PzMasterX11111
private theorem pM1PzMasterX111 : Done 16 1 xpM1PzMasterX111 :=
  Done.join (x := xpM1PzMasterX111) (by decide +kernel) checkJobM1PB18 pM1PzMasterX1111
private theorem pM1PzMasterX11 : Done 16 1 xpM1PzMasterX11 :=
  Done.join (x := xpM1PzMasterX11) (by decide +kernel) checkJobM1PB17 pM1PzMasterX111
private theorem pM1PzMasterX1 : Done 16 1 xcheckJobM1P1 :=
  Done.join (x := xcheckJobM1P1) (by decide +kernel) checkJobM1PB16 pM1PzMasterX11
theorem checkJobM1P : Done 16 1 (Job.root (roots true) 1 true ordinary1) :=
  Done.join (x := (Job.root (roots true) 1 true ordinary1)) (by decide +kernel) pM1PzMasterX0 pM1PzMasterX1

#print axioms FivePairs.ChartData.checkJobM1P
end FivePairs.ChartData
