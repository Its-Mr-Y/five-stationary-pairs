module

public import FaceSum

/-! Only the part of E=1 reachable from the ordinary exceptional boxes
needs a sign certificate. On this face b = B₀ + r/16 and the original
conditions give r < 3/4, rA ≤ 1/2 and rH ≤ 1/2. We prune only when the
closed dyadic bounds prove disjointness. -/
@[expose] public section
namespace FivePairs.Reachable
open Cover Domain CornerBatches LocalLength

def Needed (o : Orbit) : Prop :=
  o.a ≤ 1/32 ∧ o.h ≤ 1/32 ∧ o.b ≤ Geometry.C (3/8)

theorem radius {σ : ℝ} {p : Point} (hn : Needed (face σ 2 p)) :
    4 * p 0 < 3 ∧ 2 * p 0 * p 1 ≤ 1 ∧ 2 * p 0 * p 2 ≤ 1 := by
  have h := Geometry.B₀_props
  have hb : 707/1000 ≤ Geometry.B₀ := by nlinarith [h.1,h.2]
  change p 0 / 16 * p 1 ≤ 1/32 ∧ p 0 / 16 * p 2 ≤ 1/32 ∧
    Geometry.B₀ + p 0 / 16 * 1 ≤ Geometry.C (3/8) at hn
  have hh := hn.2.2
  norm_num [Geometry.C] at hh
  exact ⟨by linarith only [hb,hh],by linarith only [hn.1],by linarith only [hn.2.1]⟩

def keep (b : Box) :=
  decide (4*(b 0).lo < 3*scale ∧ 2*(b 0).lo*(b 1).lo ≤ scale*scale ∧
    2*(b 0).lo*(b 2).lo ≤ scale*scale)

theorem keep_true {σ : ℝ} {p : Point} {b : Box}
    (hp : Inside b p) (hn : Needed (face σ 2 p)) : keep b = true := by
  obtain ⟨h0,h1,h2⟩ := radius hn
  have hs : 0 < (scale:ℝ) := by norm_num [scale]
  have bound (j : ℕ) (h : 2 * p 0 * p j ≤ 1) :
      2*(b 0).lo*(b j).lo ≤ scale*scale := by
    have h' : 2 * (b 0).lo * ((b j).lo : ℝ) ≤ (scale:ℝ)*scale := calc
      _ ≤ 2*((scale:ℝ)*p 0)*(scale*p j) :=
        mul_le_mul (mul_le_mul_of_nonneg_left (hp 0).1 (by norm_num)) (hp j).1
          (by positivity) (mul_nonneg (by norm_num) ((Nat.cast_nonneg _).trans (hp 0).1))
      _ = (scale:ℝ)*scale*(2*p 0*p j) := by ring
      _ ≤ (scale:ℝ)*scale := mul_le_of_le_one_right (by positivity) h
    exact_mod_cast h'
  apply decide_eq_true
  refine ⟨?_,bound 1 h1,bound 2 h2⟩
  have e : 4 * ((b 0).lo:ℝ) < 3 * (scale:ℝ) := by
    linarith only [(hp 0).1,mul_lt_mul_of_pos_left h0 hs]
  exact_mod_cast e

def cells (b : Box) (t : Plan) : List Cell :=
  if keep b then
    match t with
    | .ordinary k => [(k,b)]
    | .corner | .collar => []
    | .split i l r => cells (left b i) l ++ cells (right b i) r
  else []

def good (sg : ℤ) (u : Cell) :=
  decide (u.1 = 2 ∨ u.1 = 3 ∨ u.1 = 4) && FaceSum.test sg u

theorem covered {sg : ℤ} {p : Point} (hn : Needed (face sg 2 p))
    (phys : Physical (face sg 2 p)) (t : Plan) (b : Box) (hi : Inside b p)
    (ht : t.check true b = true) (hc : (cells b t).all (good sg) = true) :
    Bound (face sg 2 p) 5 := by
  induction t generalizing b with
  | ordinary i =>
    simp only [cells,keep_true hi hn,ite_true,List.all_cons,List.all_nil,Bool.and_true,
      good,Bool.and_eq_true,decide_eq_true_eq] at hc
    exact test_bound (FaceSum.atLeaf hc.2 hc.1) hi phys
  | corner | collar => simp [Plan.check] at ht
  | split i l r il ir =>
    rw [cells,ite_eq_left (keep_true hi hn)] at hc
    simp only [List.all_append,Bool.and_eq_true] at hc
    rw [Plan.check,Bool.and_eq_true,Bool.and_eq_true] at ht
    rcases halves hi i with h|h
    · exact il _ h ht.1.2 hc.1
    · exact ir _ h ht.2 hc.2

def batch (sg : ℤ) (p : Plan) (i n : ℕ) : Bool :=
  (((cells unitBox p).drop i).take n).all (good sg)

structure Done (sg : ℤ) (p : Plan) (i n : ℕ) : Prop where
  proof : batch sg p i n = true

theorem Done.join {sg : ℤ} {p : Plan} {i n m : ℕ}
    (a : Done sg p i n) (b : Done sg p (i+n) m) : Done sg p i (n+m) := by
  obtain ⟨h⟩ := a
  obtain ⟨g⟩ := b
  constructor
  unfold batch at *
  rw [← List.drop_drop] at g
  have e : ∀ xs : List Cell, xs.take n ++ (xs.drop n).take m = xs.take (n+m) := by
    intro xs
    simpa only [List.take_take, min_eq_left (Nat.le_add_right n m), List.drop_take,
      Nat.add_sub_cancel_left] using List.take_append_drop n (xs.take (n+m))
  rw [← e,List.all_append,h,g]
  rfl

set_option maxRecDepth 32768
set_option maxHeartbeats 36000000

theorem count2 : (cells unitBox corner2).length = 1266 := by decide +kernel
theorem count6 : (cells unitBox corner6).length = 844 := by decide +kernel

#print axioms FivePairs.Reachable.covered
#print axioms FivePairs.Reachable.count2
#print axioms FivePairs.Reachable.count6
end FivePairs.Reachable
