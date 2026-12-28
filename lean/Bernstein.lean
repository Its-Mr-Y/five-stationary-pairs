module

public import Compact

@[expose] public section

/-!
# Midpoint subdivision for ordinary certificates

The recursion follows the rows of the triangle in IntegerReplay.Bisect.
Integer controls model the signed arithmetic shift by one bit using floor
division. Real controls share the same indexing and use exact averages.
-/

noncomputable section
namespace FivePairs.Bernstein

variable {α : Type}

/-- One row in the de Casteljau triangle. -/
def row (m : α → α → α) (p : ℕ → α) : ℕ → α := fun j => m (p j) (p (j+1))

/-- The r-th row as a function of the column. Only columns 0 through d-r
are used for a polynomial of degree d. -/
def triangle (m : α → α → α) : ℕ → (ℕ → α) → ℕ → α
  | 0, p => p
  | r+1, p => triangle m r (row m p)

theorem successor (m : α → α → α) (r : ℕ) (p : ℕ → α) (j : ℕ) :
    triangle m (r+1) p j = m (triangle m r p j) (triangle m r p (j+1)) := by
  induction r generalizing p with
  | zero => rfl
  | succ r ih => exact ih (row m p)

theorem slide (m : α → α → α) (d : ℕ) (p : ℕ → α) (j : ℕ) :
    triangle m d p (j+1) = triangle m d (fun i => p (i+1)) j := by
  induction d generalizing p with
  | zero => rfl
  | succ d ih => exact ih (row m p)

theorem local_eq (m : α → α → α) {d j : ℕ} {p q : ℕ → α}
    (h : ∀ k, j ≤ k → k ≤ j+d → p k = q k) :
    triangle m d p j = triangle m d q j := by
  induction d generalizing j with
  | zero => exact h j le_rfl le_rfl
  | succ d ih =>
    rw [successor,successor,ih (j := j) (fun k u v => h k u (by omega)),
      ih (j := j+1) (fun k u v => h k (by omega) (by omega))]

/-- The first column and the opposite edge of the triangle. -/
def side (m : α → α → α) (right : Bool) (d : ℕ) (p : ℕ → α) (j : ℕ) :=
  if right then triangle m (d-j) p j else triangle m j p 0

def mix (t a b : ℝ) := (1-t)*a + t*b

def eval (d : ℕ) (p : ℕ → ℝ) (t : ℝ) := triangle (mix t) d p 0

theorem eval_succ (d : ℕ) (p : ℕ → ℝ) (t : ℝ) :
    eval (d+1) p t = mix t (eval d p t) (eval d (fun j => p (j+1)) t) := by
  unfold eval
  rw [successor,slide]

theorem eval_linear (d : ℕ) (p q : ℕ → ℝ) (t u : ℝ) :
    eval d (fun j => mix u (p j) (q j)) t = mix u (eval d p t) (eval d q t) := by
  induction d generalizing p q with
  | zero => rfl
  | succ d ih =>
    rw [eval_succ,eval_succ d p,eval_succ d q,ih,ih (fun j => p (j+1)) (fun j => q (j+1))]
    unfold mix
    ring

theorem eval_row (d : ℕ) (p : ℕ → ℝ) (t u : ℝ) :
    eval d (row (mix u) p) t = mix u (eval d p t) (eval d (fun j => p (j+1)) t) :=
  eval_linear d p (fun j => p (j+1)) t u

theorem left_exact (d : ℕ) (p : ℕ → ℝ) (t : ℝ) :
    eval d (side (mix (1/2)) false d p) t = eval d p (t/2) := by
  induction d generalizing p with
  | zero => rfl
  | succ d ih =>
    rw [eval_succ,eval_succ d p]
    change mix t (eval d (side (mix (1/2)) false d p) t)
      (eval d (side (mix (1/2)) false d (row (mix (1/2)) p)) t) = _
    rw [ih,ih,eval_row]
    unfold mix
    ring

theorem right_exact (d : ℕ) (p : ℕ → ℝ) (t : ℝ) :
    eval d (side (mix (1/2)) true d p) t = eval d p ((1+t)/2) := by
  induction d generalizing p with
  | zero => rfl
  | succ d ih =>
    let m := mix (1/2)
    have h₁ : eval d (side m true (d+1) p) t = eval d (side m true d (row m p)) t := by
      apply local_eq
      intro k _ h
      have he : d+1-k = d-k+1 := by omega
      simp only [side,ite_true,he,triangle]
    have h₂ : (fun j => side m true (d+1) p (j+1)) =
        side m true d (fun j => p (j+1)) := by
      funext j
      simp only [side, ite_true, Nat.succ_sub_succ_eq_sub, slide]
    rw [eval_succ,eval_succ d p,h₁,h₂]
    unfold m
    rw [ih,ih,eval_row]
    unfold mix
    ring

def half (right : Bool) (t : ℝ) := if right then (1+t)/2 else t/2

theorem exact_split (right : Bool) (d : ℕ) (p : ℕ → ℝ) (t : ℝ) :
    eval d (side (mix (1/2)) right d p) t = eval d p (half right t) := by
  cases right
  · exact left_exact d p t
  · exact right_exact d p t

private theorem mix_pos {t a b : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1) (ha : 0<a) (hb : 0<b) :
    0 < mix t a b := by
  unfold mix
  rcases ht.2.eq_or_lt with h | h
  · simpa [h] using hb
  exact add_pos_of_pos_of_nonneg (mul_pos (sub_pos.mpr h) ha) (mul_nonneg ht.1 hb.le)

theorem eval_pos {d : ℕ} {p : ℕ → ℝ} {t : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1)
    (hp : ∀ j ≤ d, 0 < p j) : 0 < eval d p t := by
  induction d generalizing p with
  | zero => exact hp 0 le_rfl
  | succ d ih =>
    rw [eval_succ]
    exact mix_pos ht (ih (fun j hj => hp j (by omega)))
      (ih (fun j hj => hp (j+1) (by omega)))

/-! Integer rounding and its error bound. -/

def average (a b : ℤ) : ℤ := (a+b)/2

theorem round_error (a b : ℤ) :
    |(average a b : ℝ) - mix (1/2) a b| ≤ 1 := by
  have h₁ : 2*average a b ≤ a+b := by unfold average; omega
  have h₂ : a+b ≤ 2*average a b+1 := by unfold average; omega
  have h₃ : 2*(average a b : ℝ) ≤ a+b := by exact_mod_cast h₁
  have h₄ : (a : ℝ)+b ≤ 2*(average a b : ℝ)+1 := by exact_mod_cast h₂
  unfold mix
  exact abs_le.mpr ⟨by linarith,by linarith⟩

theorem triangle_error {d j : ℕ} {p : ℕ → ℝ} {q : ℕ → ℤ} {e : ℝ}
    (h : ∀ k, j ≤ k → k ≤ j+d → |(q k : ℝ) - p k| ≤ e) :
    |(triangle (α := ℤ) average d q j : ℝ) - triangle (mix (1/2)) d p j| ≤ e+d := by
  induction d generalizing j with
  | zero => simpa [triangle] using h j le_rfl le_rfl
  | succ d ih =>
    have h₁ := abs_le.mp (ih (j := j) (fun k u v => h k u (by omega)))
    have h₂ := abs_le.mp (ih (j := j+1) (fun k u v => h k (by omega) (by omega)))
    have h₃ := abs_le.mp (round_error (triangle average d q j) (triangle average d q (j+1)))
    rw [successor,successor]
    unfold mix at h₁ h₂ h₃ ⊢
    rw [Nat.cast_succ]
    exact abs_le.mpr ⟨by linarith,by linarith⟩

theorem side_error (right : Bool) {d : ℕ} {p : ℕ → ℝ} {q : ℕ → ℤ} {e : ℝ}
    (h : ∀ k ≤ d, |(q k : ℝ) - p k| ≤ e) (j : ℕ) (hj : j ≤ d) :
    |(side (α := ℤ) average right d q j : ℝ) - side (mix (1/2)) right d p j| ≤ e+d := by
  cases right
  · refine (triangle_error (d := j) (j := 0) (fun k _ v => h k (by omega))).trans ?_
    exact add_le_add_right (by exact_mod_cast hj) _
  · refine (triangle_error (d := d-j) (j := j) (fun k _ v => h k (by omega))).trans ?_
    exact add_le_add_right (by exact_mod_cast Nat.sub_le d j) _

#print axioms FivePairs.Bernstein.exact_split
#print axioms FivePairs.Bernstein.side_error


/-! Tensor products. The first list is the list of degrees, e.g. [9,5,10,10].
Only indices j ≤ d in each axis are ever queried. -/

abbrev Controls (α : Type) := List ℕ → α
abbrev Params := ℕ → ℝ

def all : List ℕ → (List ℕ → Prop) → Prop
  | [], P => P []
  | d::ds, P => ∀ j ≤ d, all ds (fun js => P (j::js))

def tensor : List ℕ → Controls ℝ → Params → ℝ
  | [], p, _ => p []
  | d::ds, p, x =>
      eval d (fun j => tensor ds (fun js => p (j::js)) (fun i => x (i+1))) (x 0)

theorem tensor_linear (ds : List ℕ) (p q : Controls ℝ) (x : Params) (u : ℝ) :
    tensor ds (fun js => mix u (p js) (q js)) x = mix u (tensor ds p x) (tensor ds q x) := by
  induction ds generalizing x p q with
  | nil => rfl
  | cons d ds ih =>
    simp only [tensor, ih]
    exact eval_linear d _ _ _ _

theorem tensor_triangle (ds : List ℕ) (p : ℕ → Controls ℝ) (x : Params) (u : ℝ) (d i : ℕ) :
    tensor ds (fun js => triangle (mix u) d (fun j => p j js) i) x =
      triangle (mix u) d (fun j => tensor ds (p j) x) i := by
  induction d generalizing i with
  | zero => rfl
  | succ d ih =>
    simp only [successor,tensor_linear,ih]

theorem tensor_side (ds : List ℕ) (p : ℕ → Controls ℝ) (x : Params) (right : Bool) (d i : ℕ) :
    tensor ds (fun js => side (mix (1/2)) right d (fun j => p j js) i) x =
      side (mix (1/2)) right d (fun j => tensor ds (p j) x) i := by
  cases right <;> exact tensor_triangle ds p x _ _ _

theorem tensor_pos (ds : List ℕ) (p : Controls ℝ) (x : Params)
    (hx : ∀ i, x i ∈ Set.Icc (0 : ℝ) 1) (hp : all ds (fun js => 0 < p js)) :
    0 < tensor ds p x := by
  induction ds generalizing p x with
  | nil => exact hp
  | cons d ds ih =>
    rw [tensor]
    apply eval_pos (hx 0)
    intro j hj
    exact ih _ _ (fun i => hx (i+1)) (hp j hj)

/-- Subdivide axis k of degree d. All other axis indices are held fixed. -/
def bisect (m : α → α → α) (right : Bool) (d : ℕ) : ℕ → Controls α → Controls α
  | _, p, [] => p []
  | 0, p, j::js => side m right d (fun i => p (i::js)) j
  | k+1, p, j::js => bisect m right d k (fun is => p (j::is)) js

def rescale (right : Bool) (k : ℕ) (x : Params) : Params :=
  fun i => if i = k then half right (x i) else x i

/-- Splitting a tensor along any axis exactly reparametrizes the box. -/
theorem tensor_split (preDims postDims : List ℕ) (d : ℕ) (p : Controls ℝ)
    (x : Params) (right : Bool) :
    tensor (preDims ++ d::postDims) (bisect (mix (1/2)) right d preDims.length p) x =
    tensor (preDims ++ d::postDims) p (rescale right preDims.length x) := by
  induction preDims generalizing p x with
  | nil =>
    simp only [List.nil_append,List.length_nil,tensor,bisect]
    have he : (fun i => rescale right 0 x (i+1)) = (fun i => x (i+1)) := by
      funext i
      simp [rescale]
    rw [he]
    have hm (j : ℕ) := tensor_side postDims (fun j js => p (j::js)) (fun i => x (i+1)) right d j
    simp only [hm]
    exact exact_split right d _ _
  | cons a tail ih =>
    have he : (fun i => rescale right (tail.length+1) x (i+1)) =
        rescale right tail.length (fun i => x (i+1)) := by
      funext i
      simp [rescale]
    simp only [List.cons_append,List.length_cons,tensor,bisect,ih,he,
      show rescale right (tail.length+1) x 0 = x 0 by simp [rescale]]

def close (ds : List ℕ) (e : ℝ) (p : Controls ℝ) (q : Controls ℤ) : Prop :=
  all ds (fun js => |(q js : ℝ) - p js| ≤ e)

/-- Transpose a finite uniform family of pointwise conditions to work on one
control polygon at a time, with all remaining coordinates fixed. -/
private theorem all_comm (ds : List ℕ) (d : ℕ) (P : ℕ → List ℕ → Prop) :
    (∀ j ≤ d, all ds (P j)) ↔ all ds (fun js => ∀ j ≤ d, P j js) := by
  induction ds generalizing P with
  | nil => rfl
  | cons a ds ih =>
    rw [all]
    constructor
    · intro h k hk
      exact (ih (fun j js => P j (k::js))).mp (fun j hj => h j hj k hk)
    · intro h j hj k hk
      exact (ih (fun j js => P j (k::js))).mpr (h k hk) j hj

private theorem all_imp {ds : List ℕ} {P Q : List ℕ → Prop}
    (h : all ds P) (g : ∀ js, P js → Q js) : all ds Q := by
  induction ds generalizing P Q with
  | nil => exact g [] h
  | cons d ds ih =>
    intro j hj
    exact ih (h j hj) (fun js => g (j::js))

/-- One tensor subdivision adds at most the degree of that axis to
the per-control error budget. -/
theorem tensor_error (preDims postDims : List ℕ) (d : ℕ) {p : Controls ℝ} {q : Controls ℤ}
    {e : ℝ} (h : close (preDims ++ d::postDims) e p q) (right : Bool) :
    close (preDims ++ d::postDims) (e+d) (bisect (mix (1/2)) right d preDims.length p)
      (bisect average right d preDims.length q) := by
  induction preDims generalizing p q with
  | nil =>
    have hg := (all_comm postDims d (fun i js => |(q (i::js) : ℝ) - p (i::js)| ≤ e)).mp h
    intro j hj
    exact all_imp hg (fun js hj' => side_error right (p := fun i => p (i::js))
      (q := fun i => q (i::js)) hj' j hj)
  | cons a tail ih =>
    intro j hj
    exact ih (p := fun js => p (j::js)) (q := fun js => q (j::js)) (h j hj)

theorem positive_of_floor {ds : List ℕ} {p : Controls ℝ} {q : Controls ℤ} {e : ℝ}
    (h : close ds e p q) (hf : all ds (fun js => e < (q js : ℝ))) (x : Params)
    (hx : ∀ i, x i ∈ Set.Icc (0 : ℝ) 1) : 0 < tensor ds p x := by
  apply tensor_pos ds p x hx
  unfold close at h
  induction ds generalizing p q with
  | nil =>
    have hs := (abs_le.mp (show |(q [] : ℝ)-p []| ≤ e from h)).2
    change e < (q [] : ℝ) at hf
    change 0 < p []
    linarith
  | cons d ds ih =>
    intro j hj
    exact ih (p := fun js => p (j::js)) (q := fun js => q (j::js)) (h j hj) (hf j hj)

#print axioms FivePairs.Bernstein.tensor_split
#print axioms FivePairs.Bernstein.tensor_error
#print axioms FivePairs.Bernstein.positive_of_floor


/-! Combining the three alternatives in IntegerReplay.Sign. -/

theorem eval_neg (d : ℕ) (p : ℕ → ℝ) (t : ℝ) :
    eval d (fun j => -p j) t = -eval d p t := by
  induction d generalizing p with
  | zero => rfl
  | succ d ih =>
    rw [eval_succ,eval_succ d p,ih,ih (fun j => p (j+1))]
    unfold mix
    ring

theorem tensor_neg (ds : List ℕ) (p : Controls ℝ) (x : Params) :
    tensor ds (fun js => -p js) x = -tensor ds p x := by
  induction ds generalizing x p with
  | nil => rfl
  | cons d ds ih =>
    simp only [tensor, ih]
    exact eval_neg d _ _

theorem negative_of_floor {ds : List ℕ} {p : Controls ℝ} {q : Controls ℤ} {e : ℝ}
    (h : close ds e p q) (hf : all ds (fun js => e < -(q js : ℝ))) (x : Params)
    (hx : ∀ i, x i ∈ Set.Icc (0 : ℝ) 1) : tensor ds p x < 0 := by
  rw [← neg_pos, ← tensor_neg]
  apply positive_of_floor (q := fun js => -q js) (e := e) _ _ _ hx
  · exact all_imp h (fun js hh => by
      rw [Int.cast_neg,neg_sub_neg,abs_sub_comm]
      exact hh)
  · simpa only [Int.cast_neg] using hf

theorem half_covers (x : Params) (k : ℕ) (hx : ∀ i, x i ∈ Set.Icc (0 : ℝ) 1) :
    ∃ (r : Bool) (y : Params), (∀ i, y i ∈ Set.Icc (0 : ℝ) 1) ∧ rescale r k y = x := by
  rcases le_total (x k) (1/2) with h | h
  · refine ⟨false, fun i => if i=k then 2*x i else x i,?_,?_⟩
    · intro i
      by_cases hi : i=k
      · subst i
        simp only [ite_true]
        exact ⟨by linarith only [(hx k).1],by linarith only [h]⟩
      · simpa [hi] using hx i
    · funext i
      by_cases hi : i=k <;> simp [rescale,half,hi]
  · refine ⟨true, fun i => if i=k then 2*x i-1 else x i,?_,?_⟩
    · intro i
      by_cases hi : i=k
      · subst i
        simp only [ite_true]
        exact ⟨by linarith only [h],by linarith only [(hx k).2]⟩
      · simpa [hi] using hx i
    · funext i
      by_cases hi : i=k <;> simp [rescale,half,hi]

theorem close.mono {ds : List ℕ} {e f : ℝ} {p : Controls ℝ} {q : Controls ℤ}
    (h : close ds e p q) (he : e ≤ f) : close ds f p q :=
  all_imp h (fun _ hg => hg.trans he)

/-- At every split both arrays must be subdivided along the same axis.
The degrees may differ, as they do for the quintic and its derivative. -/
inductive Pass : List ℕ → List ℕ → ℝ → Controls ℤ → Controls ℤ → Prop where
  | positive {ds es : List ℕ} {e : ℝ} {p q : Controls ℤ} :
      all ds (fun js => e < (p js : ℝ)) → Pass ds es e p q
  | negative {ds es : List ℕ} {e : ℝ} {p q : Controls ℤ} :
      all ds (fun js => e < -(p js : ℝ)) → Pass ds es e p q
  | increasing {ds es : List ℕ} {e : ℝ} {p q : Controls ℤ} :
      all es (fun js => e < (q js : ℝ)) → Pass ds es e p q
  | split {ds ds' es es' : List ℕ} {d g : ℕ} {e : ℝ} {p q : Controls ℤ}
      (axis : ds.length = es.length)
      (children : ∀ r : Bool, Pass (ds ++ d::ds') (es ++ g::es') (e + (max d g : ℕ))
        (bisect average r d ds.length p) (bisect average r g es.length q)) :
      Pass (ds ++ d::ds') (es ++ g::es') e p q

theorem Pass.sound {ds es : List ℕ} {e : ℝ} {u v : Controls ℤ}
    (cert : Pass ds es e u v) {p q : Controls ℝ} (hp : close ds e p u)
    (hq : close es e q v) (x : Params) (hx : ∀ i, x i ∈ Set.Icc (0 : ℝ) 1) :
    tensor ds p x ≠ 0 ∨ 0 < tensor es q x := by
  induction cert generalizing p q x with
  | positive h => exact Or.inl (positive_of_floor hp h x hx).ne'
  | negative h => exact Or.inl (negative_of_floor hp h x hx).ne
  | increasing h => exact Or.inr (positive_of_floor hq h x hx)
  | @split ds ds' es es' d g e u v axis children ih =>
    obtain ⟨r,y,hy,he⟩ := half_covers x ds.length hx
    have hp' := tensor_error ds ds' d hp r
    have hq' := tensor_error es es' g hq r
    have h := ih r (hp'.mono (add_le_add_right (by exact_mod_cast le_max_left d g) _))
      (hq'.mono (add_le_add_right (by exact_mod_cast le_max_right d g) _)) y hy
    rw [tensor_split,tensor_split,← axis,he] at h
    exact h

#print axioms FivePairs.Bernstein.Pass.sound


/-! The six arrays after applying either sign in IntegerReplay.Visit.
The derivative uses the last five of these same arrays. The common positive
factor L may include both the powers of two and the denominator multiplier. -/

def signed (L a b c d e s : ℝ) : ℕ → ℝ
  | 0 => L*(2*s*e)
  | 1 => L*(2*d)
  | 2 => L*(3*s*c)
  | 3 => L*(7*b)
  | 4 => L*(28*s*a)
  | _ => L*252

theorem value_identity (L a b c d e s u : ℝ) :
    eval 5 (signed L a b c d e s) u = 2*L*Compact.valueChart a b c d e s u := by
  norm_num [eval,triangle,row,mix,signed,Compact.valueChart,Compact.bern5]
  ring

theorem slope_identity (L a b c d e s u : ℝ) :
    eval 4 (fun i => signed L a b c d e s (i+1)) u =
      (2/5)*L*Compact.slopeChart a b c d s u := by
  norm_num [eval,triangle,row,mix,signed,Compact.slopeChart,Compact.bern4]
  ring

def rows (table : ℕ → Controls ℝ) (offset : ℕ) : Controls ℝ
  | [] => 0
  | j::js => table (j+offset) js

/-- A finite integer subdivision certificate for a family of six arrays.
The real tensor identities and initial integer error bounds are explicit
conditions on the external data. -/
def Checked (ds : List ℕ) (x : Params) (L a b c d e s : ℝ) : Prop :=
  ∃ (table : ℕ → Controls ℝ) (u v : Controls ℤ) (err : ℝ),
    (∀ j ≤ 5, tensor ds (table j) x = signed L a b c d e s j) ∧
    close (5::ds) err (rows table 0) u ∧ close (4::ds) err (rows table 1) v ∧
    Pass (5::ds) (4::ds) err u v

private def prepend (u : ℝ) (x : Params) : Params
  | 0 => u
  | i+1 => x i

theorem Checked.signs {ds : List ℕ} {x : Params} {L a b c d e s : ℝ}
    (cert : Checked ds x L a b c d e s) (hL : 0 < L)
    (hx : ∀ i, x i ∈ Set.Icc (0 : ℝ) 1) {z : ℝ} (hz : z ∈ Set.Icc (0 : ℝ) 1) :
    Compact.valueChart a b c d e s z ≠ 0 ∨ 0 < Compact.slopeChart a b c d s z := by
  obtain ⟨table,u,v,err,h,hp,hq,tree⟩ := cert
  have hz' : ∀ i, prepend z x i ∈ Set.Icc (0 : ℝ) 1 := by
    rintro (_|i)
    · exact hz
    · exact hx i
  have passed := tree.sound hp hq (prepend z x) hz'
  have he : tensor (5::ds) (rows table 0) (prepend z x) =
      2*L*Compact.valueChart a b c d e s z := by
    rw [← value_identity]
    apply local_eq
    intro k _ hk
    exact h k hk
  have hd : tensor (4::ds) (rows table 1) (prepend z x) =
      (2/5)*L*Compact.slopeChart a b c d s z := by
    rw [← slope_identity L a b c d e s z]
    apply local_eq
    intro k _ hk
    exact h (k+1) (by omega)
  rw [he,hd] at passed
  rcases passed with hv | hv
  · exact Or.inl (fun heq => hv (by rw [heq,mul_zero]))
  · exact Or.inr (pos_of_mul_pos_right hv (by positivity))

theorem checked_upward {ds : List ℕ} {x : Params} {L a b c d e : ℝ}
    (hL : 0 < L) (hx : ∀ i, x i ∈ Set.Icc (0 : ℝ) 1)
    (plus : Checked ds x L a b c d e 1) (minus : Checked ds x L a b c d e (-1)) :
    ∀ t : ℝ, (Compact.poly a b c d e).IsRoot t →
      0 < (Compact.poly a b c d e).derivative.eval t := by
  apply Compact.upward_of_charts
  intro s hs z hz
  have hz' : z ∈ Set.Icc (0 : ℝ) 1 := ⟨hz.1,hz.2.le⟩
  rcases hs with rfl | rfl
  · exact plus.signs hL hx hz'
  · exact minus.signs hL hx hz'

#print axioms FivePairs.Bernstein.checked_upward

end FivePairs.Bernstein
