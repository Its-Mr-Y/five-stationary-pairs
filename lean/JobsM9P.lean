module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 20000000
set_option maxRecDepth 32768
set_option Elab.async false

private def uM9P_0L := (Job.root (roots true) 9 true ordinary1).child false
private def uM9P_0R := (Job.root (roots true) 9 true ordinary1).child true
private def uM9P_1L := uM9P_0L.child false
private def uM9P_1R := uM9P_0L.child true
private def uM9P_2L := uM9P_1L.child false
private def uM9P_2R := uM9P_1L.child true
private def uM9P_3L := uM9P_2L.child false
private def uM9P_3R := uM9P_2L.child true
private def uM9P_4L := uM9P_3L.child false
private def uM9P_4R := uM9P_3L.child true
private theorem uM9P_5 : Done 16 9 uM9P_4L := ⟨by decide +kernel⟩
private def uM9P_6L := uM9P_4R.child false
private def uM9P_6R := uM9P_4R.child true
private def uM9P_7L := uM9P_6L.child false
private def uM9P_7R := uM9P_6L.child true
private theorem uM9P_8 : Done 16 9 uM9P_7L := ⟨by decide +kernel⟩
private def uM9P_9L := uM9P_7R.child false
private def uM9P_9R := uM9P_7R.child true
private theorem uM9P_10 : Done 16 9 uM9P_9L := ⟨by decide +kernel⟩
private theorem uM9P_11 : Done 16 9 uM9P_9R := ⟨by decide +kernel⟩
private theorem uM9P_9 : Done 16 9 uM9P_7R :=
  Done.join (x := uM9P_7R) (by decide +kernel) uM9P_10 uM9P_11
private theorem uM9P_7 : Done 16 9 uM9P_6L :=
  Done.join (x := uM9P_6L) (by decide +kernel) uM9P_8 uM9P_9
private theorem uM9P_12 : Done 16 9 uM9P_6R := ⟨by decide +kernel⟩
private theorem uM9P_6 : Done 16 9 uM9P_4R :=
  Done.join (x := uM9P_4R) (by decide +kernel) uM9P_7 uM9P_12
private theorem uM9P_4 : Done 16 9 uM9P_3L :=
  Done.join (x := uM9P_3L) (by decide +kernel) uM9P_5 uM9P_6
private theorem uM9P_13 : Done 16 9 uM9P_3R := ⟨by decide +kernel⟩
private theorem uM9P_3 : Done 16 9 uM9P_2L :=
  Done.join (x := uM9P_2L) (by decide +kernel) uM9P_4 uM9P_13
private theorem uM9P_14 : Done 16 9 uM9P_2R := ⟨by decide +kernel⟩
private theorem uM9P_2 : Done 16 9 uM9P_1L :=
  Done.join (x := uM9P_1L) (by decide +kernel) uM9P_3 uM9P_14
private theorem uM9P_15 : Done 16 9 uM9P_1R := ⟨by decide +kernel⟩
private theorem uM9P_1 : Done 16 9 uM9P_0L :=
  Done.join (x := uM9P_0L) (by decide +kernel) uM9P_2 uM9P_15
private theorem uM9P_16 : Done 16 9 uM9P_0R := ⟨by decide +kernel⟩
theorem checkJobM9P : Done 16 9 (Job.root (roots true) 9 true ordinary1) :=
  Done.join (x := (Job.root (roots true) 9 true ordinary1)) (by decide +kernel) uM9P_1 uM9P_16

#print axioms FivePairs.ChartData.checkJobM9P
end FivePairs.ChartData
