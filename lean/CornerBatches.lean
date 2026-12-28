module

public import CheckSlopes

/-! Certify the remaining signs using contiguous slices of the indicated
leaves. Arbitrary order of checking is harmless: the combination theorem
requires coverage of the whole list, without gaps. -/
@[expose] public section
namespace FivePairs.CornerBatches
open Cover Domain CornerTables

abbrev Cell := ℕ × Box

def todo (b : Box) : Plan → List Cell
  | .ordinary i => if i = 2 ∨ i = 3 ∨ i = 4 then [(i,b)] else []
  | .corner | .collar => []
  | .split i l h => todo (left b i) l ++ todo (right b i) h

theorem length (b : Box) (t : Plan) : (todo b t).length = count t := by
  induction t generalizing b with
  | ordinary i => rw [todo,count]; split <;> rfl
  | split i l h il ih => rw [todo,count,List.length_append,il,ih]
  | corner | collar => rfl

def batch (sg : ℤ) (j : ℕ) (p : Plan) (i n : ℕ) : Bool :=
  (((todo unitBox p).drop i).take n).all (test sg j)

theorem join {sg : ℤ} {j : ℕ} {p : Plan} {i n m : ℕ}
    (h : batch sg j p i n = true) (g : batch sg j p (i+n) m = true) :
    batch sg j p i (n+m) = true := by
  unfold batch at *
  rw [← List.drop_drop] at g
  have e : ∀ xs : List Cell, xs.take n ++ (xs.drop n).take m = xs.take (n+m) := by
    intro xs
    simpa only [List.take_take, min_eq_left (Nat.le_add_right n m), List.drop_take,
      Nat.add_sub_cancel_left] using List.take_append_drop n (xs.take (n+m))
  rw [← e,List.all_append,h,g]
  rfl

theorem cover {sg : ℤ} {j : ℕ} (p : Plan) (b : Box)
    (ok : (todo b p).all (test sg j) = true) :
    p.AtLeaves (rest sg j) b := by
  induction p generalizing b with
  | ordinary i =>
    intro hi
    simp only [todo,hi,ite_true,List.all_cons,List.all_nil,Bool.and_true] at ok
    exact Rows.Bank.test valid ok
  | corner | collar => trivial
  | split i l r hl hr =>
    rw [todo,List.all_append,Bool.and_eq_true] at ok
    exact ⟨hl _ ok.1,hr _ ok.2⟩

theorem finish {sg : ℤ} {j : ℕ} {p : Plan} {n : ℕ}
    (hn : count p ≤ n)
    (ok : batch sg j p 0 n = true) : p.AtLeaves (rest sg j) unitBox := by
  apply cover
  rwa [batch,List.drop_zero,List.take_of_length_le (by rwa [length])] at ok

/-- Keep kernel conversion of adjacent indices separate from evaluation. -/
structure Done (sg : ℤ) (j : ℕ) (p : Plan) (i n : ℕ) : Prop where
  proof : batch sg j p i n = true

theorem Done.join {sg : ℤ} {j : ℕ} {p : Plan} {i n m : ℕ}
    (h : Done sg j p i n) (g : Done sg j p (i+n) m) :
    Done sg j p i (n+m) := ⟨CornerBatches.join h.proof g.proof⟩

end FivePairs.CornerBatches
