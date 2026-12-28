module

public import TableOne
public import TableHalf
public import TableTwo
public import ZeroFaces

/-! All seven rescaled projection indices are covered by exact identities.
The remaining sign decisions are closed computations on fixed data. -/

@[expose] public section
namespace FivePairs.CornerTables
open Cover Domain Rows

def bank : Bank := ⟨Rows.One.table, Rows.Half.table, Rows.Two.table⟩

theorem valid : bank.Valid := ⟨Rows.One.correct, Rows.Half.correct, Rows.Two.correct⟩

/-- The six sign computations, with all parameters and tables fixed. -/
def replay : Bool :=
  bank.tree (-1) 0 unitBox corner0 && bank.tree (-1) 1 unitBox corner1 &&
  bank.tree (-1) 2 unitBox corner2 && bank.tree 1 0 unitBox corner4 &&
  bank.tree 1 1 unitBox corner5 && bank.tree 1 2 unitBox corner6

theorem sound (ok : replay = true) : CornerChecks := by
  simp only [replay,Bool.and_eq_true] at ok
  obtain ⟨⟨⟨⟨⟨a,b⟩,c⟩,d⟩,e⟩,f⟩ := ok
  exact Bank.cornerChecks valid a b c d e f

theorem five_if_replayed (ordinary : Ordinary.Remaining) (boxes : replay = true) :
    AllLengths 5 ∧ GeometricBound 5 :=
  NearOpposition.five_of_signs (Ordinary.restore ordinary) (sound boxes)

def small (i : ℕ) := decide (i ≠ 0 ∧ i ≠ 2 ∧ i ≠ 3 ∧ i ≠ 4)

def takeSmall (b : Box) : Plan → List (ℕ × Box)
  | .ordinary i => if small i then [(i,b)] else []
  | .corner | .collar => []
  | .split i l r => takeSmall (left b i) l ++ takeSmall (right b i) r

def test (sg : ℤ) (j : ℕ) (u : ℕ × Box) := bank.check sg j u.1 u.2

def rest (σ : ℝ) (j k : ℕ) (b : Box) :=
  (k = 2 ∨ k = 3 ∨ k = 4) → Test (face σ j) true k b

theorem restore {sg : ℤ} {j : ℕ} (p : Plan) (b : Box)
    (ok : (takeSmall b p).all (test sg j) = true)
    (hr : p.AtLeaves (rest sg j) b) : p.AtLeaves (Scan.other sg j) b := by
  induction p generalizing b with
  | ordinary i =>
    intro h
    by_cases hx : i = 2 ∨ i = 3 ∨ i = 4
    · exact hr hx
    have h₁ : small i = true := by simp [small]; omega
    simp only [takeSmall,h₁,ite_true,List.all_cons,List.all_nil,Bool.and_true] at ok
    exact Bank.test valid ok
  | corner | collar => trivial
  | split i l r hl hr' =>
    rw [takeSmall,List.all_append,Bool.and_eq_true] at ok
    rw [Plan.AtLeaves] at hr
    exact ⟨hl _ ok.1 hr.1,hr' _ ok.2 hr.2⟩

theorem batch {sg : ℤ} {j : ℕ} {bs : List (ℕ × Box)} (n : ℕ)
    (first : (bs.take n).all (test sg j) = true)
    (next : (bs.drop n).all (test sg j) = true) : bs.all (test sg j) = true := by
  have h := List.all_append (xs := bs.take n) (ys := bs.drop n) (f := test sg j)
  rwa [List.take_append_drop,first,next] at h

def Remaining : Prop :=
  corner0.AtLeaves (rest (-1) 0) unitBox ∧
  corner1.AtLeaves (rest (-1) 1) unitBox ∧
  corner2.AtLeaves (rest (-1) 2) unitBox ∧
  corner4.AtLeaves (rest 1 0) unitBox ∧
  corner5.AtLeaves (rest 1 1) unitBox ∧
  corner6.AtLeaves (rest 1 2) unitBox

def count : Plan → ℕ
  | .ordinary i => if i = 2 ∨ i = 3 ∨ i = 4 then 1 else 0
  | .corner | .collar => 0
  | .split _ l r => count l + count r

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
theorem outstanding :
    count corner0 + count corner1 + count corner2 + count corner4 +
    count corner5 + count corner6 = 17671 := by decide +kernel

#print axioms FivePairs.CornerTables.valid
#print axioms FivePairs.CornerTables.sound
#print axioms FivePairs.CornerTables.outstanding
end FivePairs.CornerTables
