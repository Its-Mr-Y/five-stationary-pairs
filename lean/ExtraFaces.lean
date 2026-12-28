module

public import ReachableDomain
public import SumSpeed

/-!
# Completing the original E = 1 faces

`live` records whether every strict ancestor passed `Reachable.keep`.
After the first failure all descendants are extra, even if a later box
passes. Both traversals use the same plan, axes and dyadic halves.
-/
@[expose] public section
namespace FivePairs.ExtraFaces
open Cover CornerTables

abbrev Checker := ℤ → CornerBatches.Cell → Bool

def Sound (check : Checker) : Prop :=
  ∀ {sg : ℤ} {i : ℕ} {b : Box}, check sg (i,b) = true → rest (sg:ℝ) 2 i b

def test (sg : ℤ) (u : CornerBatches.Cell) : Bool :=
  SumSpeed.test sg u || CornerTables.test sg 2 u

theorem test_sound : Sound test := by
  intro sg i b ok
  rw [test,Bool.or_eq_true] at ok
  rcases ok with h | h
  · exact SumSpeed.atLeaf h
  · intro _
    exact Rows.Bank.test CornerTables.valid h

def extras (live : Bool) (b : Box) : Plan → List CornerBatches.Cell
  | .ordinary i => if live && Reachable.keep b then [] else [(i,b)]
  | .corner | .collar => []
  | .split i l r =>
    let next := live && Reachable.keep b
    extras next (left b i) l ++ extras next (right b i) r

/-- The portion of the reachable list still present at a given subtree. -/
def kept (live : Bool) (b : Box) (t : Plan) : List CornerBatches.Cell :=
  if live then Reachable.cells b t else []

theorem kept_leaf (live : Bool) (b : Box) (i : ℕ) :
    kept live b (.ordinary i) = if live && Reachable.keep b then [(i,b)] else [] := by
  cases live <;> simp [kept,Reachable.cells]

theorem kept_split (live : Bool) (b : Box) (i : ℕ) (l r : Plan) :
    kept live b (.split i l r) =
      kept (live && Reachable.keep b) (left b i) l ++
      kept (live && Reachable.keep b) (right b i) r := by
  cases live <;> cases hk : Reachable.keep b <;> simp [kept,Reachable.cells,hk]

theorem partition (live : Bool) (b : Box) (t : Plan) :
    (extras live b t).length + (kept live b t).length = t.count := by
  induction t generalizing live b with
  | ordinary i => rw [kept_leaf,extras]; split <;> rfl
  | corner | collar => simp [extras,kept,Reachable.cells,Plan.count]
  | split i l r il ir =>
    simp only [extras,kept_split,List.length_append,Plan.count]
    rw [Nat.add_add_add_comm,il,ir]

/-- Each ordinary leaf receives one certificate, either from the original
reachable computation or from the complementary checker. -/
theorem cover {check : Checker} (sound : Sound check) {sg : ℤ}
    (live : Bool) (b : Box) (t : Plan)
    (h : (kept live b t).all (Reachable.good sg) = true)
    (o : (extras live b t).all (check sg) = true) : t.AtLeaves (rest sg 2) b := by
  induction t generalizing live b with
  | ordinary i =>
    rw [kept_leaf] at h
    rw [extras] at o
    by_cases hk : (live && Reachable.keep b) = true
    · simp only [hk,ite_true,List.all_cons,List.all_nil,Bool.and_true,
        Reachable.good,Bool.and_eq_true] at h
      exact FaceSum.atLeaf h.2
    · simp only [ite_eq_right hk,List.all_cons,List.all_nil,Bool.and_true] at o
      exact sound o
  | corner | collar => trivial
  | split i l r il ir =>
    rw [kept_split,List.all_append,Bool.and_eq_true] at h
    simp only [extras,List.all_append,Bool.and_eq_true] at o
    exact ⟨il _ _ h.1 o.1,ir _ _ h.2 o.2⟩

structure Job where
  live : Bool
  b : Box
  t : Plan

def Job.root (t : Plan) : Job := ⟨true,unitBox,t⟩

def Job.fork (x : Job) : Bool :=
  match x.t with
  | .split _ _ _ => true
  | _ => false

def Job.child (x : Job) (r : Bool) : Job :=
  match x.t with
  | .split i lo hi =>
    ⟨x.live && Reachable.keep x.b, if r then right x.b i else left x.b i,
      if r then hi else lo⟩
  | _ => x

def Job.follow (x : Job) (path : List Bool) : Job := path.foldl Job.child x

def Job.cells (x : Job) := extras x.live x.b x.t

/-- A subtree can be discharged by `⟨by decide +kernel⟩` or split at a
plan fork. The checker is a parameter; its soundness is needed only once. -/
structure Done (check : Checker) (sg : ℤ) (x : Job) : Prop where
  proof : x.cells.all (check sg) = true

theorem Done.join {check : Checker} {sg : ℤ} {x : Job} (fork : x.fork = true)
    (l : Done check sg (x.child false)) (h : Done check sg (x.child true)) :
    Done check sg x := by
  rcases x with ⟨live,b,t⟩
  cases t with
  | ordinary | corner | collar => simp [Job.fork] at fork
  | split i lo hi =>
    constructor
    simp only [Job.cells,extras,List.all_append,Bool.and_eq_true]
    exact ⟨l.proof,h.proof⟩

theorem Done.joinAt {check : Checker} {sg : ℤ} {x : Job} {path : List Bool}
    (fork : (x.follow path).fork = true)
    (l : Done check sg (x.follow (path ++ [false])))
    (h : Done check sg (x.follow (path ++ [true]))) : Done check sg (x.follow path) := by
  apply Done.join fork <;> simp only [Job.follow,List.foldl_append,List.foldl_cons,
    List.foldl_nil] at l h ⊢
  · exact l
  · exact h

theorem root_count {t : Plan} {n m : ℕ} (hn : (Reachable.cells unitBox t).length = n)
    (ht : t.count = m + n) : (Job.root t).cells.length = m := by
  have h := partition true unitBox t
  rw [ht,show kept true unitBox t = Reachable.cells unitBox t from rfl,hn] at h
  exact Nat.add_right_cancel h

-- Only count the plan labels here; reuse the certified reachable lengths.
set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
theorem count2 : (Job.root corner2).cells.length = 12844 :=
  root_count Reachable.count2 (by decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
theorem count6 : (Job.root corner6).cells.length = 1525 :=
  root_count Reachable.count6 (by decide +kernel)

theorem atLeaves {check : Checker} (sound : Sound check) {sg : ℤ} {t : Plan} {n : ℕ}
    (hn : (Reachable.cells unitBox t).length = n) (h : Reachable.Done sg t 0 n)
    (o : Done check sg (Job.root t)) : t.AtLeaves (rest sg 2) unitBox := by
  have ok := h.proof
  rw [Reachable.batch,List.drop_zero,List.take_of_length_le hn.le] at ok
  exact cover sound true unitBox t ok o.proof

theorem remaining_of_sound {check : Checker} (sound : Sound check)
    (h2 : Reachable.Done (-1) corner2 0 1266) (h6 : Reachable.Done 1 corner6 0 844)
    (o2 : Done check (-1) (Job.root corner2)) (o6 : Done check 1 (Job.root corner6))
    (v5 : corner5.AtLeaves (rest 1 1) unitBox) : CornerTables.Remaining := by
  refine ⟨CornerBatches.verified0,CornerBatches.verified1,?_,CornerBatches.verified4,v5,?_⟩
  · simpa only [Int.cast_neg,Int.cast_one] using atLeaves sound Reachable.count2 h2 o2
  · simpa only [Int.cast_one] using atLeaves sound Reachable.count6 h6 o6

theorem remaining
    (h2 : Reachable.Done (-1) corner2 0 1266) (h6 : Reachable.Done 1 corner6 0 844)
    (o2 : Done test (-1) (Job.root corner2)) (o6 : Done test 1 (Job.root corner6))
    (v5 : corner5.AtLeaves (rest 1 1) unitBox) : CornerTables.Remaining :=
  remaining_of_sound test_sound h2 h6 o2 o6 v5

#print axioms FivePairs.ExtraFaces.Done.join
#print axioms FivePairs.ExtraFaces.count2
#print axioms FivePairs.ExtraFaces.count6
#print axioms FivePairs.ExtraFaces.remaining
end FivePairs.ExtraFaces
