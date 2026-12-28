module

public import Results

/-! Partition the outstanding corner obligations by projection index.
A verified evaluator can work on small independent batches of matching boxes. -/

@[expose] public section
namespace FivePairs.Scan
open Cover Domain

def pick (k : ℕ) (b : Box) : Plan → List Box
  | .ordinary n => if n = k then [b] else []
  | .corner | .collar => []
  | .split i l r => pick k (left b i) l ++ pick k (right b i) r

def except (k : ℕ) (f : ℕ → Box → Prop) : ℕ → Box → Prop :=
  fun j b => j ≠ k → f j b

theorem combine {k : ℕ} {f : ℕ → Box → Prop} (t : Plan) (b : Box)
    (hc : ∀ c ∈ pick k b t, f k c) (hr : t.AtLeaves (except k f) b) : t.AtLeaves f b := by
  induction t generalizing b with
  | ordinary j =>
    by_cases e : j = k
    · subst j
      exact hc b (by simp [pick])
    · exact hr e
  | corner | collar => trivial
  | split i l r ihl ihr =>
    rw [Plan.AtLeaves] at hr ⊢
    rw [pick] at hc
    exact ⟨ihl _ (fun c h => hc c (List.mem_append_left _ h)) hr.1,
      ihr _ (fun c h => hc c (List.mem_append_right _ h)) hr.2⟩

def check (test : Box → Bool) (boxes : List Box) := boxes.all test

theorem checked {test : Box → Bool} {k : ℕ} {f : ℕ → Box → Prop} {t : Plan} {b : Box}
    (h : ∀ c, test c = true → f k c) (ok : check test (pick k b t) = true)
    (rest : t.AtLeaves (except k f) b) : t.AtLeaves f b :=
  combine t b (fun c hc => h c (List.all_eq_true.mp ok c hc)) rest

theorem batch {test : Box → Bool} {bs : List Box} (n : ℕ)
    (first : check test (bs.take n) = true)
    (next : check test (bs.drop n) = true) : check test bs = true := by
  unfold check at *
  have h := List.all_append (xs := bs.take n) (ys := bs.drop n) (f := test)
  rwa [List.take_append_drop,first,next] at h

def countOther (k : ℕ) : Plan → ℕ
  | .ordinary j => if j = k then 0 else 1
  | .corner | .collar => 0
  | .split _ l r => countOther k l + countOther k r

theorem counts (k : ℕ) (t : Plan) (b : Box) :
    (pick k b t).length + countOther k t = t.count := by
  induction t generalizing b with
  | ordinary j => by_cases e : j=k <;> simp [pick,countOther,Plan.count,e]
  | corner | collar => rfl
  | split i l r ihl ihr =>
    rw [pick,countOther,List.length_append,Plan.count]
    have := ihl (left b i)
    have := ihr (right b i)
    omega

def other (σ : ℝ) (j : ℕ) := except 0 (Test (face σ j) true)

def Nonzero : Prop :=
  corner0.AtLeaves (other (-1) 0) unitBox ∧
  corner1.AtLeaves (other (-1) 1) unitBox ∧
  corner2.AtLeaves (other (-1) 2) unitBox ∧
  corner4.AtLeaves (other 1 0) unitBox ∧
  corner5.AtLeaves (other 1 1) unitBox ∧
  corner6.AtLeaves (other 1 2) unitBox

set_option maxRecDepth 8192
set_option maxHeartbeats 12000000

theorem size_zero :
    (pick 0 unitBox corner0).length + (pick 0 unitBox corner1).length +
    (pick 0 unitBox corner2).length + (pick 0 unitBox corner4).length +
    (pick 0 unitBox corner5).length + (pick 0 unitBox corner6).length = 249 := by decide +kernel

theorem size_nonzero :
    countOther 0 corner0 + countOther 0 corner1 + countOther 0 corner2 +
    countOther 0 corner4 + countOther 0 corner5 + countOther 0 corner6 = 17703 := by decide +kernel

#print axioms FivePairs.Scan.size_zero
#print axioms FivePairs.Scan.size_nonzero
end FivePairs.Scan
