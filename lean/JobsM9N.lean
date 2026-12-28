module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 20000000
set_option maxRecDepth 32768
set_option Elab.async false

private def uM9N_0L := (Job.root (roots true) 9 false ordinary1).child false
private def uM9N_0R := (Job.root (roots true) 9 false ordinary1).child true
private def uM9N_1L := uM9N_0L.child false
private def uM9N_1R := uM9N_0L.child true
private def uM9N_2L := uM9N_1L.child false
private def uM9N_2R := uM9N_1L.child true
private def uM9N_3L := uM9N_2L.child false
private def uM9N_3R := uM9N_2L.child true
private def uM9N_4L := uM9N_3L.child false
private def uM9N_4R := uM9N_3L.child true
private theorem uM9N_5 : Done 16 9 uM9N_4L := ⟨by decide +kernel⟩
private def uM9N_6L := uM9N_4R.child false
private def uM9N_6R := uM9N_4R.child true
private def uM9N_7L := uM9N_6L.child false
private def uM9N_7R := uM9N_6L.child true
private theorem uM9N_8 : Done 16 9 uM9N_7L := ⟨by decide +kernel⟩
private def uM9N_9L := uM9N_7R.child false
private def uM9N_9R := uM9N_7R.child true
private theorem uM9N_10 : Done 16 9 uM9N_9L := ⟨by decide +kernel⟩
private theorem uM9N_11 : Done 16 9 uM9N_9R := ⟨by decide +kernel⟩
private theorem uM9N_9 : Done 16 9 uM9N_7R :=
  Done.join (x := uM9N_7R) (by decide +kernel) uM9N_10 uM9N_11
private theorem uM9N_7 : Done 16 9 uM9N_6L :=
  Done.join (x := uM9N_6L) (by decide +kernel) uM9N_8 uM9N_9
private theorem uM9N_12 : Done 16 9 uM9N_6R := ⟨by decide +kernel⟩
private theorem uM9N_6 : Done 16 9 uM9N_4R :=
  Done.join (x := uM9N_4R) (by decide +kernel) uM9N_7 uM9N_12
private theorem uM9N_4 : Done 16 9 uM9N_3L :=
  Done.join (x := uM9N_3L) (by decide +kernel) uM9N_5 uM9N_6
private theorem uM9N_13 : Done 16 9 uM9N_3R := ⟨by decide +kernel⟩
private theorem uM9N_3 : Done 16 9 uM9N_2L :=
  Done.join (x := uM9N_2L) (by decide +kernel) uM9N_4 uM9N_13
private theorem uM9N_14 : Done 16 9 uM9N_2R := ⟨by decide +kernel⟩
private theorem uM9N_2 : Done 16 9 uM9N_1L :=
  Done.join (x := uM9N_1L) (by decide +kernel) uM9N_3 uM9N_14
private theorem uM9N_15 : Done 16 9 uM9N_1R := ⟨by decide +kernel⟩
private theorem uM9N_1 : Done 16 9 uM9N_0L :=
  Done.join (x := uM9N_0L) (by decide +kernel) uM9N_2 uM9N_15
private theorem uM9N_16 : Done 16 9 uM9N_0R := ⟨by decide +kernel⟩
theorem checkJobM9N : Done 16 9 (Job.root (roots true) 9 false ordinary1) :=
  Done.join (x := (Job.root (roots true) 9 false ordinary1)) (by decide +kernel) uM9N_1 uM9N_16

#print axioms FivePairs.ChartData.checkJobM9N
end FivePairs.ChartData
