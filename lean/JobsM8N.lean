module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 20000000
set_option maxRecDepth 32768
set_option Elab.async false

private def uM8N_0L := (Job.root (roots true) 8 false ordinary1).child false
private def uM8N_0R := (Job.root (roots true) 8 false ordinary1).child true
private def uM8N_1L := uM8N_0L.child false
private def uM8N_1R := uM8N_0L.child true
private def uM8N_2L := uM8N_1L.child false
private def uM8N_2R := uM8N_1L.child true
private theorem uM8N_3 : Done 16 8 uM8N_2L := ⟨by decide +kernel⟩
private def uM8N_4L := uM8N_2R.child false
private def uM8N_4R := uM8N_2R.child true
private def uM8N_5L := uM8N_4L.child false
private def uM8N_5R := uM8N_4L.child true
private theorem uM8N_6 : Done 16 8 uM8N_5L := ⟨by decide +kernel⟩
private theorem uM8N_7 : Done 16 8 uM8N_5R := ⟨by decide +kernel⟩
private theorem uM8N_5 : Done 16 8 uM8N_4L :=
  Done.join (x := uM8N_4L) (by decide +kernel) uM8N_6 uM8N_7
private theorem uM8N_8 : Done 16 8 uM8N_4R := ⟨by decide +kernel⟩
private theorem uM8N_4 : Done 16 8 uM8N_2R :=
  Done.join (x := uM8N_2R) (by decide +kernel) uM8N_5 uM8N_8
private theorem uM8N_2 : Done 16 8 uM8N_1L :=
  Done.join (x := uM8N_1L) (by decide +kernel) uM8N_3 uM8N_4
private def uM8N_9L := uM8N_1R.child false
private def uM8N_9R := uM8N_1R.child true
private def uM8N_10L := uM8N_9L.child false
private def uM8N_10R := uM8N_9L.child true
private theorem uM8N_11 : Done 16 8 uM8N_10L := ⟨by decide +kernel⟩
private def uM8N_12L := uM8N_10R.child false
private def uM8N_12R := uM8N_10R.child true
private def uM8N_13L := uM8N_12L.child false
private def uM8N_13R := uM8N_12L.child true
private theorem uM8N_14 : Done 16 8 uM8N_13L := ⟨by decide +kernel⟩
private def uM8N_15L := uM8N_13R.child false
private def uM8N_15R := uM8N_13R.child true
private def uM8N_16L := uM8N_15L.child false
private def uM8N_16R := uM8N_15L.child true
private theorem uM8N_17 : Done 16 8 uM8N_16L := ⟨by decide +kernel⟩
private theorem uM8N_18 : Done 16 8 uM8N_16R := ⟨by decide +kernel⟩
private theorem uM8N_16 : Done 16 8 uM8N_15L :=
  Done.join (x := uM8N_15L) (by decide +kernel) uM8N_17 uM8N_18
private theorem uM8N_19 : Done 16 8 uM8N_15R := ⟨by decide +kernel⟩
private theorem uM8N_15 : Done 16 8 uM8N_13R :=
  Done.join (x := uM8N_13R) (by decide +kernel) uM8N_16 uM8N_19
private theorem uM8N_13 : Done 16 8 uM8N_12L :=
  Done.join (x := uM8N_12L) (by decide +kernel) uM8N_14 uM8N_15
private theorem uM8N_20 : Done 16 8 uM8N_12R := ⟨by decide +kernel⟩
private theorem uM8N_12 : Done 16 8 uM8N_10R :=
  Done.join (x := uM8N_10R) (by decide +kernel) uM8N_13 uM8N_20
private theorem uM8N_10 : Done 16 8 uM8N_9L :=
  Done.join (x := uM8N_9L) (by decide +kernel) uM8N_11 uM8N_12
private theorem uM8N_21 : Done 16 8 uM8N_9R := ⟨by decide +kernel⟩
private theorem uM8N_9 : Done 16 8 uM8N_1R :=
  Done.join (x := uM8N_1R) (by decide +kernel) uM8N_10 uM8N_21
private theorem uM8N_1 : Done 16 8 uM8N_0L :=
  Done.join (x := uM8N_0L) (by decide +kernel) uM8N_2 uM8N_9
private def uM8N_22L := uM8N_0R.child false
private def uM8N_22R := uM8N_0R.child true
private theorem uM8N_23 : Done 16 8 uM8N_22L := ⟨by decide +kernel⟩
private theorem uM8N_24 : Done 16 8 uM8N_22R := ⟨by decide +kernel⟩
private theorem uM8N_22 : Done 16 8 uM8N_0R :=
  Done.join (x := uM8N_0R) (by decide +kernel) uM8N_23 uM8N_24
theorem checkJobM8N : Done 16 8 (Job.root (roots true) 8 false ordinary1) :=
  Done.join (x := (Job.root (roots true) 8 false ordinary1)) (by decide +kernel) uM8N_1 uM8N_22

#print axioms FivePairs.ChartData.checkJobM8N
end FivePairs.ChartData
