module

public import JobsP8NG0
public import JobsP8NG1

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP8N0 := (Job.root (roots false) 8 false ordinary0).child false
private def xcheckJobP8N1 := (Job.root (roots false) 8 false ordinary0).child true
private def xpP8NzMasterX10 := xcheckJobP8N1.child false
private def xpP8NzMasterX11 := xcheckJobP8N1.child true
private def xpP8NzMasterX110 := xpP8NzMasterX11.child false
private theorem pP8NzMasterX110 : Done 16 8 xpP8NzMasterX110 := ⟨by decide +kernel⟩
private def xpP8NzMasterX111 := xpP8NzMasterX11.child true
private def xpP8NzMasterX1110 := xpP8NzMasterX111.child false
private theorem pP8NzMasterX1110 : Done 16 8 xpP8NzMasterX1110 := ⟨by decide +kernel⟩
private def xpP8NzMasterX1111 := xpP8NzMasterX111.child true
private def xpP8NzMasterX11110 := xpP8NzMasterX1111.child false
private def xpP8NzMasterX11111 := xpP8NzMasterX1111.child true
private def xpP8NzMasterX111110 := xpP8NzMasterX11111.child false
private def xpP8NzMasterX111111 := xpP8NzMasterX11111.child true
private def xpP8NzMasterX1111110 := xpP8NzMasterX111111.child false
private def xpP8NzMasterX1111111 := xpP8NzMasterX111111.child true
private theorem pP8NzMasterX111111 : Done 16 8 xpP8NzMasterX111111 :=
  Done.join (x := xpP8NzMasterX111111) (by decide +kernel) checkJobP8NB4 checkJobP8NB5
private theorem pP8NzMasterX11111 : Done 16 8 xpP8NzMasterX11111 :=
  Done.join (x := xpP8NzMasterX11111) (by decide +kernel) checkJobP8NB3 pP8NzMasterX111111
private theorem pP8NzMasterX1111 : Done 16 8 xpP8NzMasterX1111 :=
  Done.join (x := xpP8NzMasterX1111) (by decide +kernel) checkJobP8NB2 pP8NzMasterX11111
private theorem pP8NzMasterX111 : Done 16 8 xpP8NzMasterX111 :=
  Done.join (x := xpP8NzMasterX111) (by decide +kernel) pP8NzMasterX1110 pP8NzMasterX1111
private theorem pP8NzMasterX11 : Done 16 8 xpP8NzMasterX11 :=
  Done.join (x := xpP8NzMasterX11) (by decide +kernel) pP8NzMasterX110 pP8NzMasterX111
private theorem pP8NzMasterX1 : Done 16 8 xcheckJobP8N1 :=
  Done.join (x := xcheckJobP8N1) (by decide +kernel) checkJobP8NB1 pP8NzMasterX11
theorem checkJobP8N : Done 16 8 (Job.root (roots false) 8 false ordinary0) :=
  Done.join (x := (Job.root (roots false) 8 false ordinary0)) (by decide +kernel) checkJobP8NB0 pP8NzMasterX1

#print axioms FivePairs.ChartData.checkJobP8N
end FivePairs.ChartData
