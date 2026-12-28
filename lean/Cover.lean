module

public import Mathlib.Analysis.Calculus.LocalExtr.Polynomial
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum

/-! Closed dyadic boxes and the two types of partition trees.
The ordinary trees defer two exceptional regions. The rescaled trees
must cover all points of all eight faces without any exclusions. -/

@[expose] public section
namespace FivePairs.Cover

def scale : ℕ := 1048576 * 1073741824

structure Range where
  lo : ℕ
  hi : ℕ

abbrev Box := ℕ → Range
abbrev Point := ℕ → ℝ

def unitBox : Box := fun _ => ⟨0,scale⟩
def mid (r : Range) := (r.lo+r.hi)/2
def left (b : Box) (i : ℕ) : Box :=
  fun j => if j=i then ⟨(b i).lo,mid (b i)⟩ else b j
def right (b : Box) (i : ℕ) : Box :=
  fun j => if j=i then ⟨mid (b i),(b i).hi⟩ else b j

def Inside (b : Box) (p : Point) : Prop :=
  ∀ j, (b j).lo ≤ (scale : ℝ) * p j ∧ (scale : ℝ) * p j ≤ (b j).hi

theorem halves {b : Box} {p : Point} (hp : Inside b p) (i : ℕ) :
    Inside (left b i) p ∨ Inside (right b i) p := by
  rcases le_total ((scale : ℝ)*p i) (mid (b i)) with hl | hr
  · left
    intro j
    by_cases e : j=i
    · subst j; simpa [left] using And.intro (hp i).1 hl
    · simpa [left,e] using hp j
  · right
    intro j
    by_cases e : j=i
    · subst j; simpa [right] using And.intro hr (hp i).2
    · simpa [right,e] using hp j

inductive Plan where
  | ordinary (slopeIndex : ℕ)
  | corner
  | collar
  | split (axis : ℕ) (low high : Plan)

/-- Exact inclusion tests use integers. -/
def Plan.check (rescaled : Bool) (b : Box) : Plan → Bool
  | .ordinary k => decide (k < if rescaled then 7 else 11)
  | .corner => !rescaled && decide ((b 0).hi * 32 ≤ scale) &&
      decide ((b 1).hi * 32 ≤ scale) && decide (3*scale ≤ (b 2).lo * 8) &&
      decide ((b 2).hi * 16 ≤ 7*scale)
  | .collar => !rescaled && decide (99999*scale ≤ (b 0).lo * 100000)
  | .split i l h => decide (i < if rescaled then 5 else 4) &&
      l.check rescaled (left b i) && h.check rescaled (right b i)

def Plan.count : Plan → ℕ
  | .ordinary _ => 1
  | .corner | .collar => 0
  | .split _ l h => l.count + h.count

/-- Finitary requirement at the ordinary leaves. -/
def Plan.AtLeaves (test : ℕ → Box → Prop) (b : Box) : Plan → Prop
  | .ordinary k => test k b
  | .corner | .collar => True
  | .split i l h => l.AtLeaves test (left b i) ∧ h.AtLeaves test (right b i)

def InCorner (p : Point) : Prop :=
  p 0 ≤ 1/32 ∧ p 1 ≤ 1/32 ∧ 3/8 ≤ p 2 ∧ p 2 ≤ 7/16

/-- If a point is in a certified tree, some requested leaf test covers it,
or the point is provably in the exceptional domain. -/
theorem Plan.cover (tree : Plan) {rescaled : Bool} {b : Box} {p : Point}
    {test : ℕ → Box → Prop} (check : tree.check rescaled b = true)
    (ht : tree.AtLeaves test b) (hp : Inside b p) :
    (∃ k cell, test k cell ∧ Inside cell p) ∨
      (rescaled = false ∧ (InCorner p ∨ 99999/100000 ≤ p 0)) := by
  induction tree generalizing b with
  | ordinary k => exact Or.inl ⟨k,b,ht,hp⟩
  | split i l h ih₁ ih₂ =>
    simp only [Plan.check, Bool.and_eq_true] at check
    rw [AtLeaves] at ht
    rcases halves hp i with h | h
    · exact ih₁ check.1.2 ht.1 h
    · exact ih₂ check.2 ht.2 h
  | collar =>
    simp only [Plan.check, Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at check
    refine Or.inr ⟨check.1, Or.inr ?_⟩
    have hn : 99999*(scale:ℝ) ≤ (b 0).lo * (100000:ℝ) := by exact_mod_cast check.2
    have hl := (hp 0).1
    norm_num [scale] at hn hl
    linarith
  | corner =>
    simp only [Plan.check, Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at check
    obtain ⟨⟨⟨⟨e,a⟩,d⟩,l⟩,u⟩ := check
    refine Or.inr ⟨e, Or.inl ?_⟩
    have A : (b 0).hi * (32:ℝ) ≤ scale := by exact_mod_cast a
    have D : (b 1).hi * (32:ℝ) ≤ scale := by exact_mod_cast d
    have L : 3*(scale:ℝ) ≤ (b 2).lo * (8:ℝ) := by exact_mod_cast l
    have U : (b 2).hi * (16:ℝ) ≤ 7*(scale:ℝ) := by exact_mod_cast u
    have h₀ := hp 0
    have h₁ := hp 1
    have h₂ := hp 2
    norm_num [scale] at A D L U h₀ h₁ h₂
    unfold InCorner
    exact ⟨by linarith,by linarith,by linarith,by linarith⟩

#print axioms FivePairs.Cover.Plan.cover
end FivePairs.Cover
