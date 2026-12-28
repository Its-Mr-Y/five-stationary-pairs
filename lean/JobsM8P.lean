module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 20000000
set_option maxRecDepth 32768
set_option Elab.async false

private def uM8P_0L := (Job.root (roots true) 8 true ordinary1).child false
private def uM8P_0R := (Job.root (roots true) 8 true ordinary1).child true
private def uM8P_1L := uM8P_0L.child false
private def uM8P_1R := uM8P_0L.child true
private def uM8P_2L := uM8P_1L.child false
private def uM8P_2R := uM8P_1L.child true
private theorem uM8P_3 : Done 16 8 uM8P_2L := ⟨by decide +kernel⟩
private def uM8P_4L := uM8P_2R.child false
private def uM8P_4R := uM8P_2R.child true
private def uM8P_5L := uM8P_4L.child false
private def uM8P_5R := uM8P_4L.child true
private theorem uM8P_6 : Done 16 8 uM8P_5L := ⟨by decide +kernel⟩
private theorem uM8P_7 : Done 16 8 uM8P_5R := ⟨by decide +kernel⟩
private theorem uM8P_5 : Done 16 8 uM8P_4L :=
  Done.join (x := uM8P_4L) (by decide +kernel) uM8P_6 uM8P_7
private theorem uM8P_8 : Done 16 8 uM8P_4R := ⟨by decide +kernel⟩
private theorem uM8P_4 : Done 16 8 uM8P_2R :=
  Done.join (x := uM8P_2R) (by decide +kernel) uM8P_5 uM8P_8
private theorem uM8P_2 : Done 16 8 uM8P_1L :=
  Done.join (x := uM8P_1L) (by decide +kernel) uM8P_3 uM8P_4
private def uM8P_9L := uM8P_1R.child false
private def uM8P_9R := uM8P_1R.child true
private def uM8P_10L := uM8P_9L.child false
private def uM8P_10R := uM8P_9L.child true
private theorem uM8P_11 : Done 16 8 uM8P_10L := ⟨by decide +kernel⟩
private def uM8P_12L := uM8P_10R.child false
private def uM8P_12R := uM8P_10R.child true
private def uM8P_13L := uM8P_12L.child false
private def uM8P_13R := uM8P_12L.child true
private theorem uM8P_14 : Done 16 8 uM8P_13L := ⟨by decide +kernel⟩
private def uM8P_15L := uM8P_13R.child false
private def uM8P_15R := uM8P_13R.child true
private def uM8P_16L := uM8P_15L.child false
private def uM8P_16R := uM8P_15L.child true
private theorem uM8P_17 : Done 16 8 uM8P_16L := ⟨by decide +kernel⟩
private theorem uM8P_18 : Done 16 8 uM8P_16R := ⟨by decide +kernel⟩
private theorem uM8P_16 : Done 16 8 uM8P_15L :=
  Done.join (x := uM8P_15L) (by decide +kernel) uM8P_17 uM8P_18
private theorem uM8P_19 : Done 16 8 uM8P_15R := ⟨by decide +kernel⟩
private theorem uM8P_15 : Done 16 8 uM8P_13R :=
  Done.join (x := uM8P_13R) (by decide +kernel) uM8P_16 uM8P_19
private theorem uM8P_13 : Done 16 8 uM8P_12L :=
  Done.join (x := uM8P_12L) (by decide +kernel) uM8P_14 uM8P_15
private theorem uM8P_20 : Done 16 8 uM8P_12R := ⟨by decide +kernel⟩
private theorem uM8P_12 : Done 16 8 uM8P_10R :=
  Done.join (x := uM8P_10R) (by decide +kernel) uM8P_13 uM8P_20
private theorem uM8P_10 : Done 16 8 uM8P_9L :=
  Done.join (x := uM8P_9L) (by decide +kernel) uM8P_11 uM8P_12
private theorem uM8P_21 : Done 16 8 uM8P_9R := ⟨by decide +kernel⟩
private theorem uM8P_9 : Done 16 8 uM8P_1R :=
  Done.join (x := uM8P_1R) (by decide +kernel) uM8P_10 uM8P_21
private theorem uM8P_1 : Done 16 8 uM8P_0L :=
  Done.join (x := uM8P_0L) (by decide +kernel) uM8P_2 uM8P_9
private def uM8P_22L := uM8P_0R.child false
private def uM8P_22R := uM8P_0R.child true
private theorem uM8P_23 : Done 16 8 uM8P_22L := ⟨by decide +kernel⟩
private theorem uM8P_24 : Done 16 8 uM8P_22R := ⟨by decide +kernel⟩
private theorem uM8P_22 : Done 16 8 uM8P_0R :=
  Done.join (x := uM8P_0R) (by decide +kernel) uM8P_23 uM8P_24
theorem checkJobM8P : Done 16 8 (Job.root (roots true) 8 true ordinary1) :=
  Done.join (x := (Job.root (roots true) 8 true ordinary1)) (by decide +kernel) uM8P_1 uM8P_22

#print axioms FivePairs.ChartData.checkJobM8P
end FivePairs.ChartData
