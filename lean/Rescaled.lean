module

public import Domain
public import Bernstein

@[expose] public section

/-!
# Directed integer arithmetic for the rescaled sign tests

The last stage of `review/FixedReplay.cs` checks a lower quadratic for the
derivative and, if needed, two finite intervals for the scaled quintic.
All arithmetic here uses unbounded integers on the same 2⁻⁴⁰ grid.
The bounds on the inputs remain explicit hypotheses of the final lemma.
-/

namespace FivePairs.Rescaled
open Bernstein Rescaling


def scale : ℤ := 1099511627776

theorem positive : 0 < (scale : ℝ) := by norm_num [scale]

structure Z where
  lo : ℤ
  hi : ℤ
  deriving Repr

def Covers (w : Z) (x : ℝ) : Prop := (w.lo : ℝ) ≤ (scale:ℝ)*x ∧ (scale:ℝ)*x ≤ w.hi

def Z.add (a b : Z) : Z := ⟨a.lo+b.lo,a.hi+b.hi⟩
def Z.sub (a b : Z) : Z := ⟨a.lo-b.hi,a.hi-b.lo⟩
def Z.times (z : ℤ) (a : Z) : Z :=
  if 0 ≤ z then ⟨z*a.lo,z*a.hi⟩ else ⟨z*a.hi,z*a.lo⟩
def Z.mid (a b : Z) : Z := ⟨(a.lo+b.lo)/2, (a.hi+b.hi+1)/2⟩
def Z.mul (a b : Z) : Z :=
  let l := min (min (a.lo*b.lo) (a.lo*b.hi)) (min (a.hi*b.lo) (a.hi*b.hi))
  let h := max (max (a.lo*b.lo) (a.lo*b.hi)) (max (a.hi*b.lo) (a.hi*b.hi))
  ⟨l/scale,-((-h)/scale)⟩

instance : Add Z := ⟨Z.add⟩
instance : Sub Z := ⟨Z.sub⟩
instance : Mul Z := ⟨Z.mul⟩

variable {a b : Z} {x y : ℝ}

theorem Covers.add (ha : Covers a x) (hb : Covers b y) : Covers (a+b) (x+y) := by
  unfold Covers
  change ((a.lo+b.lo:ℤ):ℝ) ≤ _ ∧ _ ≤ ((a.hi+b.hi:ℤ):ℝ)
  rw [Int.cast_add, Int.cast_add, mul_add]
  exact ⟨add_le_add ha.1 hb.1, add_le_add ha.2 hb.2⟩

theorem Covers.sub (ha : Covers a x) (hb : Covers b y) : Covers (a-b) (x-y) := by
  unfold Covers
  change ((a.lo-b.hi:ℤ):ℝ) ≤ _ ∧ _ ≤ ((a.hi-b.lo:ℤ):ℝ)
  rw [Int.cast_sub, Int.cast_sub, mul_sub]
  exact ⟨sub_le_sub ha.1 hb.2, sub_le_sub ha.2 hb.1⟩

theorem Covers.times (ha : Covers a x) (z : ℤ) : Covers (a.times z) ((z:ℝ)*x) := by
  unfold Covers Z.times
  rw [mul_left_comm]
  by_cases hz : 0 ≤ z
  · have hz' : 0 ≤ (z:ℝ) := by exact_mod_cast hz
    simp only [ite_eq_left hz, Int.cast_mul]
    exact ⟨mul_le_mul_of_nonneg_left ha.1 hz', mul_le_mul_of_nonneg_left ha.2 hz'⟩
  · have hz' : (z:ℝ) ≤ 0 := by exact_mod_cast (le_of_not_ge hz)
    simp only [ite_eq_right hz, Int.cast_mul]
    exact ⟨mul_le_mul_of_nonpos_left ha.2 hz', mul_le_mul_of_nonpos_left ha.1 hz'⟩

theorem Covers.mid (ha : Covers a x) (hb : Covers b y) :
    Covers (a.mid b) (mix (1/2) x y) := by
  have hlo : 2*(a.mid b).lo ≤ a.lo+b.lo := by unfold Z.mid; dsimp; omega
  have hhi : a.hi+b.hi ≤ 2*(a.mid b).hi := by unfold Z.mid; dsimp; omega
  have h₁ : 2*((a.mid b).lo:ℝ) ≤ (a.lo:ℝ)+b.lo := by exact_mod_cast hlo
  have h₂ : (a.hi:ℝ)+b.hi ≤ 2*((a.mid b).hi:ℝ) := by exact_mod_cast hhi
  unfold Covers mix
  constructor
  · linarith only [ha.1,hb.1,h₁]
  · linarith only [ha.2,hb.2,h₂]

private theorem rectangle {a b c d u v : ℝ}
    (h1 : a ≤ u) (h2 : u ≤ b) (h3 : c ≤ v) (h4 : v ≤ d) :
    min (min (a*c) (a*d)) (min (b*c) (b*d)) ≤ u*v ∧
    u*v ≤ max (max (a*c) (a*d)) (max (b*c) (b*d)) := by
  have low (z : ℝ) : min (z*c) (z*d) ≤ z*v := by
    rcases le_total 0 z with hz|hz
    · exact min_le_of_left_le (mul_le_mul_of_nonneg_left h3 hz)
    · exact min_le_of_right_le (mul_le_mul_of_nonpos_left h4 hz)
  have high (z : ℝ) : z*v ≤ max (z*c) (z*d) := by
    rcases le_total 0 z with hz|hz
    · exact le_max_of_le_right (mul_le_mul_of_nonneg_left h4 hz)
    · exact le_max_of_le_left (mul_le_mul_of_nonpos_left h3 hz)
  rcases le_total 0 v with hv|hv
  · exact ⟨min_le_of_left_le ((low a).trans (mul_le_mul_of_nonneg_right h1 hv)),
      le_max_of_le_right ((mul_le_mul_of_nonneg_right h2 hv).trans (high b))⟩
  · exact ⟨min_le_of_right_le ((low b).trans (mul_le_mul_of_nonpos_right h2 hv)),
      le_max_of_le_left ((mul_le_mul_of_nonpos_right h1 hv).trans (high a))⟩

theorem Covers.mul (ha : Covers a x) (hb : Covers b y) : Covers (a*b) (x*y) := by
  let l := min (min (a.lo*b.lo) (a.lo*b.hi)) (min (a.hi*b.lo) (a.hi*b.hi))
  let h := max (max (a.lo*b.lo) (a.lo*b.hi)) (max (a.hi*b.lo) (a.hi*b.hi))
  have he : (l:ℝ) ≤ (scale:ℝ)*x*((scale:ℝ)*y) ∧
      (scale:ℝ)*x*((scale:ℝ)*y) ≤ h := by
    simpa only [l,h,Int.cast_max,Int.cast_min,Int.cast_mul] using
      rectangle ha.1 ha.2 hb.1 hb.2
  have h0 : scale ≠ 0 := by decide
  have h₁ : ((l/scale:ℤ):ℝ)*scale ≤ (l:ℝ) := by
    exact_mod_cast Int.ediv_mul_le l h0
  have h₂ : (((-h)/scale:ℤ):ℝ)*scale ≤ -(h:ℝ) := by
    exact_mod_cast Int.ediv_mul_le (-h) h0
  change ((l/scale:ℤ):ℝ) ≤ (scale:ℝ)*(x*y) ∧ (scale:ℝ)*(x*y) ≤ ((-((-h)/scale):ℤ):ℝ)
  rw [Int.cast_neg]
  constructor
  · apply le_of_mul_le_mul_right _ positive
    linarith only [h₁,he.1]
  · apply le_of_mul_le_mul_right _ positive
    linarith only [h₂,he.2]

theorem Covers.pos (ha : Covers a x) (h : 0 < a.lo) : 0 < x :=
  pos_of_mul_pos_right ((show 0 < (a.lo:ℝ) by exact_mod_cast h).trans_le ha.1) positive.le

theorem Covers.neg (ha : Covers a x) (h : a.hi < 0) : x < 0 :=
  neg_of_mul_neg_right (ha.2.trans_lt (by exact_mod_cast h)) positive.le

theorem triangle_bound {p : ℕ → Z} {u : ℕ → ℝ} {d j : ℕ}
    (h : ∀ i, j ≤ i → i ≤ j+d → Covers (p i) (u i)) :
    Covers (triangle Z.mid d p j) (triangle (mix (1/2)) d u j) := by
  induction d generalizing j with
  | zero => exact h j le_rfl le_rfl
  | succ d ih =>
    rw [successor, successor]
    exact (ih (j := j) (fun i a b => h i a (by omega))).mid
      (ih (j := j+1) (fun i a b => h i (by omega) (by omega)))

def Encloses (d : ℕ) (p : ℕ → Z) (u : ℕ → ℝ) : Prop := ∀ j ≤ d, Covers (p j) (u j)

theorem Encloses.split {d : ℕ} {p : ℕ → Z} {u : ℕ → ℝ}
    (h : Encloses d p u) (r : Bool) :
    Encloses d (side Z.mid r d p) (side (mix (1/2)) r d u) := by
  intro j hj
  cases r
  · exact triangle_bound (d := j) (j := 0) (fun i _ hi => h i (by omega))
  · exact triangle_bound (d := d-j) (j := j) (fun i _ hi => h i (by omega))

/-- FixedReplay.certify, with an explicit recursion budget. -/
def leaf (p q : ℕ → Z) : Bool :=
  (List.range 3).all (fun j => decide (0 < (q j).lo)) ||
  (List.range 6).all (fun j => decide (0 < (p j).lo)) ||
  (List.range 6).all (fun j => decide ((p j).hi < 0))

def certify : ℕ → (ℕ → Z) → (ℕ → Z) → Bool
  | 0, p, q => leaf p q
  | n+1, p, q => leaf p q ||
    (certify n (side Z.mid false 5 p) (side Z.mid false 2 q) &&
     certify n (side Z.mid true 5 p) (side Z.mid true 2 q))

theorem leaf_sound {p q : ℕ → Z} {u v : ℕ → ℝ}
    (h : leaf p q = true) (hp : Encloses 5 p u) (hq : Encloses 2 q v)
    (ht : x ∈ Set.Icc (0:ℝ) 1) : eval 5 u x ≠ 0 ∨ 0 < eval 2 v x := by
  simp only [leaf,Bool.or_eq_true,List.all_eq_true,List.mem_range,decide_eq_true_eq] at h
  rcases h with (h|h)|h
  · exact Or.inr (eval_pos ht (fun j hj => (hq j hj).pos (h j (by omega))))
  · exact Or.inl (eval_pos ht (fun j hj => (hp j hj).pos (h j (by omega)))).ne'
  · have hn : 0 < eval 5 (fun j => -u j) x :=
      eval_pos ht (fun j hj => neg_pos.mpr ((hp j hj).neg (h j (by omega))))
    rw [eval_neg] at hn
    exact Or.inl (neg_pos.mp hn).ne

theorem certify_sound {d : ℕ} {p q : ℕ → Z} {u v : ℕ → ℝ}
    (h : certify d p q = true) (hp : Encloses 5 p u) (hq : Encloses 2 q v)
    (ht : x ∈ Set.Icc (0:ℝ) 1) : eval 5 u x ≠ 0 ∨ 0 < eval 2 v x := by
  induction d generalizing p q u v x with
  | zero => exact leaf_sound h hp hq ht
  | succ d ih =>
    rw [certify,Bool.or_eq_true,Bool.and_eq_true] at h
    rcases h with h|⟨hL,hR⟩
    · exact leaf_sound h hp hq ht
    rcases le_total x (1/2) with hb|hb
    · have h' := ih hL (hp.split false) (hq.split false)
        (show 2*x ∈ Set.Icc (0:ℝ) 1 from ⟨by linarith [ht.1],by linarith⟩)
      rwa [exact_split,exact_split,show half false (2*x) = x by simp [half]] at h'
    · have h' := ih hR (hp.split true) (hq.split true)
        (show 2*x-1 ∈ Set.Icc (0:ℝ) 1 from ⟨by linarith,by linarith [ht.2]⟩)
      rwa [exact_split,exact_split,show half true (2*x-1) = x by simp [half]] at h'

/-- Bernstein controls for ten times a quintic and twice a quadratic,
written in terms of their ascending power coefficients. -/
def pControls (a b c d e f : Z) : ℕ → Z
  | 0 => a.times 10
  | 1 => a.times 10 + b.times 2
  | 2 => a.times 10 + b.times 4 + c
  | 3 => a.times 10 + b.times 6 + c.times 3 + d
  | 4 => a.times 10 + b.times 8 + c.times 6 + d.times 4 + e.times 2
  | _ => (a+b+c+d+e+f).times 10

def qControls (a b c : Z) : ℕ → Z
  | 0 => a.times 2
  | 1 => a.times 2 + b
  | _ => (a+b+c).times 2

noncomputable def pReal (a b c d e f : ℝ) : ℕ → ℝ
  | 0 => 10*a
  | 1 => 10*a+2*b
  | 2 => 10*a+4*b+c
  | 3 => 10*a+6*b+3*c+d
  | 4 => 10*a+8*b+6*c+4*d+2*e
  | _ => 10*(a+b+c+d+e+f)

noncomputable def qReal (a b c : ℝ) : ℕ → ℝ
  | 0 => 2*a
  | 1 => 2*a+b
  | _ => 2*(a+b+c)

theorem p_eval (a b c d e f t : ℝ) :
    eval 5 (pReal a b c d e f) t = 10*(a+b*t+c*t^2+d*t^3+e*t^4+f*t^5) := by
  norm_num [eval,pReal,triangle,row,mix]
  ring

theorem q_eval (a b c t : ℝ) :
    eval 2 (qReal a b c) t = 2*(a+b*t+c*t^2) := by
  norm_num [eval,qReal,triangle,row,mix]
  ring

theorem p_covers {a b c d e f : Z} {x y z u v w : ℝ}
    (ha : Covers a x) (hb : Covers b y) (hc : Covers c z)
    (hd : Covers d u) (he : Covers e v) (hf : Covers f w) :
    Encloses 5 (pControls a b c d e f) (pReal x y z u v w) := by
  rintro (_|_|_|_|_|_|j) hj
  · simpa [pControls,pReal] using ha.times 10
  · simpa [pControls,pReal] using (ha.times 10).add (hb.times 2)
  · simpa [pControls,pReal] using ((ha.times 10).add (hb.times 4)).add hc
  · simpa [pControls,pReal] using (((ha.times 10).add (hb.times 6)).add (hc.times 3)).add hd
  · simpa [pControls,pReal] using
      ((((ha.times 10).add (hb.times 8)).add (hc.times 6)).add (hd.times 4)).add (he.times 2)
  · simpa [pControls,pReal] using (((((ha.add hb).add hc).add hd).add he).add hf).times 10
  · omega

theorem q_covers {a b c : Z} {x y z : ℝ}
    (ha : Covers a x) (hb : Covers b y) (hc : Covers c z) :
    Encloses 2 (qControls a b c) (qReal x y z) := by
  rintro (_|_|_|j) hj
  · simpa [qControls,qReal] using ha.times 2
  · simpa [qControls,qReal] using (ha.times 2).add hb
  · simpa [qControls,qReal] using ((ha.add hb).add hc).times 2
  · omega

/-- Intervals enclosing R, √R and the five coefficients D₁ through D₅.
D₂ = C₂ while Cᵢ = R Dᵢ for i = 1, 3, 4, 5. -/
structure Inputs where
  R : Z
  s : Z
  a : Z
  b : Z
  c : Z
  d : Z
  e : Z
  deriving Repr

def Inputs.t (w : Inputs) : Z :=
  w.b.times 105 - (w.R*w.a).times 32 * (w.R*w.a)

def Inputs.j (w : Inputs) : Z := w.s.times 30 * w.c
def Inputs.l (w : Inputs) : Z := w.d.times 5
def Inputs.jMax (w : Inputs) : ℤ := max w.j.hi (-w.j.lo)

def Inputs.p (w : Inputs) (r : ℤ) : ℕ → Z :=
  pControls w.e (w.s.times r * w.l) (w.R.times (15*r^2) * w.c)
    (w.s.times (35*r^3) * w.b) (w.R.times (70*r^4) * w.R * w.a)
    (w.R.times (126*r^5) * w.s)

def Inputs.q (w : Inputs) (r : ℤ) : ℕ → Z :=
  qControls w.l (w.j.times r) (w.t.times (r^2))

def Inputs.test (w : Inputs) (depth : ℕ) (m : ℤ) : Bool :=
  decide (0 < w.t.lo) &&
    (decide (w.jMax^2 < 4*w.t.lo*w.l.lo) ||
      (decide (0 < m ∧ w.jMax < 2*w.t.lo*m ∧ 0 < (w.t.lo*m-w.jMax)*m+w.l.lo) &&
        certify depth (w.p m) (w.q m) && certify depth (w.p (-m)) (w.q (-m))))

def Inputs.check (w : Inputs) : Bool := [1,2,4,8].any (w.test 18)

structure Valid (w : Inputs) (s a b c d e : ℝ) : Prop where
  r : Covers w.R (s^2)
  root : Covers w.s s
  A : Covers w.a a
  B : Covers w.b b
  C : Covers w.c c
  D : Covers w.d d
  E : Covers w.e e

section Validation

variable {w : Inputs} {s a b c d e : ℝ}

theorem Valid.t (h : Valid w s a b c d e) : Covers w.t (T s a b) := by
  have ha := h.r.mul h.A
  simpa only [Int.cast_ofNat, Inputs.t, T, sq, mul_assoc] using
    (h.B.times 105).sub ((ha.times 32).mul ha)

theorem Valid.j (h : Valid w s a b c d e) : Covers w.j (J s c) := by
  simpa only [Int.cast_ofNat, Inputs.j, J] using (h.root.times 30).mul h.C

theorem Valid.l (h : Valid w s a b c d e) : Covers w.l (5*d) := by
  simpa only [Int.cast_ofNat, Inputs.l] using h.D.times 5

theorem Valid.lower (h : Valid w s a b c d e) (v : ℝ) :
    quad w.t.lo w.jMax w.l.lo (-|v|) ≤ (scale:ℝ)*quad (T s a b) (J s c) (5*d) v := by
  have hj : |(scale:ℝ)*J s c| ≤ (w.jMax:ℝ) := by
    rw [Inputs.jMax,Int.cast_max,Int.cast_neg]
    apply abs_le.mpr
    exact ⟨by linarith only [h.j.1,le_max_right (w.j.hi:ℝ) (-(w.j.lo:ℝ))],
      h.j.2.trans (le_max_left _ _)⟩
  have h₁ := mul_le_mul_of_nonneg_right h.t.1 (sq_nonneg v)
  have h₂ := mul_le_mul_of_nonneg_right hj (abs_nonneg v)
  have h₃ := neg_abs_le ((scale:ℝ)*J s c*v)
  rw [abs_mul] at h₃
  unfold quad
  rw [neg_sq,sq_abs]
  linarith only [h₁,h₂,h₃,h.l.1]

/-- A paired finite interval test along v = r*u for 0 ≤ u ≤ 1. -/
theorem Valid.segment (h : Valid w s a b c d e) {depth : ℕ} {r : ℤ} {u : ℝ}
    (hc : certify depth (w.p r) (w.q r) = true) (hu : u ∈ Set.Icc (0:ℝ) 1)
    (hz : scaled s a b c d e (r*u) = 0) : 0 < quad (T s a b) (J s c) (5*d) (r*u) := by
  have hp := p_covers h.E ((h.root.times r).mul h.l) ((h.r.times (15*r^2)).mul h.C)
    ((h.root.times (35*r^3)).mul h.B) (((h.r.times (70*r^4)).mul h.r).mul h.A)
    ((h.r.times (126*r^5)).mul h.root)
  have hq := q_covers h.l (h.j.times r) (h.t.times (r^2))
  have ok := certify_sound hc hp hq hu
  rw [p_eval,q_eval] at ok
  simp only [Int.cast_pow,Int.cast_mul,Int.cast_ofNat] at ok
  rcases ok with hne|hpos
  · unfold scaled at hz
    exact False.elim (hne (by linear_combination 10*hz))
  · unfold quad
    linarith only [hpos]

/-- A global discriminant check or finite interval certificates plus the
quadratic tail inequalities imply the scaled derivative criterion. -/
theorem Valid.sound (h : Valid w s a b c d e) {depth : ℕ} {m : ℤ}
    (hok : w.test depth m = true) (v : ℝ) (hz : scaled s a b c d e v = 0) :
    0 < quad (T s a b) (J s c) (5*d) v := by
  simp only [Inputs.test,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at hok
  obtain ⟨ht, hall | ⟨⟨⟨hm,h₁,h₂⟩,hplus⟩,hminus⟩⟩ := hok
  · have ht' : 0 < (w.t.lo:ℝ) := by exact_mod_cast ht
    have hd : (w.jMax:ℝ)^2 < 4*w.t.lo*w.l.lo := by exact_mod_cast hall
    exact pos_of_mul_pos_right ((everywhere ht' hd _).trans_le (h.lower v)) positive.le
  · have ht' : 0 < (w.t.lo:ℝ) := by exact_mod_cast ht
    have hm' : 0 < (m:ℝ) := by exact_mod_cast hm
    rcases le_total (m:ℝ) |v| with hout|hin
    · have hj : 0 ≤ (w.jMax:ℝ) := by
        have hb := h.j
        unfold Inputs.jMax
        rw [Int.cast_max,Int.cast_neg]
        by_cases hh : (0:ℝ) ≤ w.j.hi
        · exact hh.trans (le_max_left _ _)
        · exact le_max_of_le_right (by linarith only [hh,hb.1,hb.2])
      have hhs : |(w.jMax:ℝ)| < 2*(w.t.lo:ℝ)*m := by
        rw [abs_of_nonneg hj]
        exact_mod_cast h₁
      have hhm : 0 < (w.t.lo:ℝ)*(m:ℝ)^2 - |(w.jMax:ℝ)| * m + w.l.lo := by
        rw [abs_of_nonneg hj, show (w.t.lo:ℝ)*(m:ℝ)^2 - w.jMax*m =
          ((w.t.lo:ℝ)*m-w.jMax)*m by ring]
        exact_mod_cast h₂
      have hv : (m:ℝ) ≤ abs (-|v|) := by simpa using hout
      exact pos_of_mul_pos_right ((tails ht' hhs hhm hv).trans_le (h.lower v)) positive.le
    · rcases le_total 0 v with hv|hv
      · rw [abs_of_nonneg hv] at hin
        have hu : v / (m:ℝ) ∈ Set.Icc (0:ℝ) 1 :=
          ⟨div_nonneg hv hm'.le,(div_le_one hm').mpr hin⟩
        have he : v = (m:ℝ)*(v/m) := (mul_div_cancel₀ _ hm'.ne').symm
        rw [he] at hz ⊢
        exact h.segment hplus hu hz
      · rw [abs_of_nonpos hv] at hin
        have hu : -v / (m:ℝ) ∈ Set.Icc (0:ℝ) 1 :=
          ⟨div_nonneg (neg_nonneg.mpr hv) hm'.le,(div_le_one hm').mpr hin⟩
        have he : v = ((-m:ℤ):ℝ)*(-v/m) := by
          rw [Int.cast_neg,neg_mul,mul_div_cancel₀ _ hm'.ne',neg_neg]
        rw [he] at hz ⊢
        exact h.segment hminus hu hz

end Validation

section Application

open Polynomial

/-- Reattach the scaled test to the actual coefficients of the projection. -/
theorem sign_of_inputs {w : Inputs} {s a b c d e : ℝ} (hs : 0 < s)
    (h : Valid w s a b c d e) (hc : w.check = true) (p : ℝ[X])
    (ha : p.coeff 8 = s^2*a) (hb : p.coeff 7 = b) (hc' : p.coeff 6 = s^2*c)
    (hd : p.coeff 5 = s^2*d) (he : p.coeff 4 = s^2*e) : Slope.signTest p := by
  obtain ⟨m, _, hm⟩ := List.any_eq_true.mp hc
  unfold Slope.signTest
  rw [ha,hb,hc',hd,he]
  dsimp only
  intro x hx
  let v := x/s
  have hv : x = s*v := (mul_div_cancel₀ x hs.ne').symm
  rw [hv] at hx ⊢
  apply lt_of_lt_of_le _ (derivative_bound s a b c d e v)
  apply mul_pos (pow_pos hs 2)
  apply h.sound hm v
  rw [IsRoot,scaled_eq] at hx
  exact (mul_eq_zero.mp hx).resolve_left (pow_ne_zero 2 hs.ne')

/-- The fixed-point enclosures used on a box must contain the exact
coefficients of the normalized projected polynomial at each physical point. -/
def Bounds (w : Inputs) (R : ℝ) (p : ℝ[X]) : Prop :=
  Valid w (Real.sqrt R) (p.coeff 8/R) (p.coeff 7) (p.coeff 6/R)
    (p.coeff 5/R) (p.coeff 4/R)

theorem Bounds.sign {w : Inputs} {R : ℝ} {p : ℝ[X]} (h : Bounds w R p)
    (hR : 0 < R) (hc : w.check = true) : Slope.signTest p := by
  apply sign_of_inputs (Real.sqrt_pos.mpr hR) h hc p
  all_goals simp only [Real.sq_sqrt hR.le, mul_div_cancel₀ _ hR.ne']

noncomputable def radius (j : ℕ) (p : Cover.Point) : ℝ :=
  p 0 / (if j < 2 then 32 else 16)

theorem radius_pos {σ : ℝ} {j : ℕ} {box : Cover.Box} {p : Cover.Point}
    (hin : Cover.Inside box p) (hphys : Domain.Physical (Domain.face σ j p)) :
    0 < radius j p := by
  have hp : 0 ≤ p 0 := by
    have hscale : 0 < (Cover.scale:ℝ) := by norm_num [Cover.scale]
    exact nonneg_of_mul_nonneg_right (le_trans (by positivity) (hin 0).1) hscale
  have hlo : 0 ≤ radius j p := by
    unfold radius
    split <;> positivity
  have ha : 0 < radius j p * (if j = 0 then 1 else p 1) := hphys.1
  exact lt_of_le_of_ne hlo (by intro h; rw [← h,zero_mul] at ha; exact lt_irrefl _ ha)

def FaceBounds (σ : ℝ) (j k : ℕ) (box : Cover.Box) (w : Inputs) : Prop :=
  ∀ p, Cover.Inside box p → Domain.Physical (Domain.face σ j p) →
    let o := Domain.face σ j p
    Bounds w (radius j p) (Slope.Q o.a o.n o.h o.b o.d o.W (Domain.slope true k))

/-- A successful integer test and sound enclosures imply the exact
leaf predicate used by the checked partition. -/
theorem test {σ : ℝ} {j k : ℕ} {box : Cover.Box} {w : Inputs}
    (h : FaceBounds σ j k box w) (hc : w.check = true) :
    Domain.Test (Domain.face σ j) true k box := by
  intro p hin hphys
  exact Bounds.sign (h p hin hphys) (radius_pos hin hphys) hc

end Application

#print axioms FivePairs.Rescaled.test

end FivePairs.Rescaled
