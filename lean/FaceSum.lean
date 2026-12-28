module

public import CornerBatches

/-! On the E=1 faces, keep the powers of R, A, H and B₀ on a common
integer denominator. Round only after summing a complete coefficient.
Only d and W can change sign. -/
@[expose] public section
namespace FivePairs.FaceSum
open Rescaled CornerEval

def degree (t : Row) := t.r+t.a+t.h+t.b
def S : ℕ := 1099511627776
def denom : ℕ := 1024 * S^21

structure Acc where
  lp : ℕ
  ln : ℕ
  hp : ℕ
  hn : ℕ

def Acc.low (x : Acc) : ℤ := (x.lp:ℤ) - x.ln
def Acc.high (x : Acc) : ℤ := (x.hp:ℤ) - x.hn
def Acc.toZ (x : Acc) : Z :=
  ⟨x.low / denom, -((-x.high)/denom)⟩

def BoundsAcc (a : Acc) (v : ℝ) :=
  (a.low:ℝ) ≤ (denom:ℝ) * (scale * v) ∧ (denom:ℝ) * (scale * v) ≤ a.high

def Acc.add (x y : Acc) : Acc := ⟨x.lp+y.lp, x.ln+y.ln, x.hp+y.hp, x.hn+y.hn⟩

theorem BoundsAcc.add {a b : Acc} {x y : ℝ} (h : BoundsAcc a x) (g : BoundsAcc b y) :
    BoundsAcc (a.add b) (x+y) := by
  unfold BoundsAcc Acc.add Acc.low Acc.high at *
  push_cast at *
  constructor <;> linarith only [h.1,g.1,h.2,g.2]

theorem BoundsAcc.out {a : Acc} {x : ℝ} (h : BoundsAcc a x) : Covers a.toZ x := by
  have hd : 0 < denom := by decide +kernel
  have hd' : 0 < (denom:ℝ) := by exact_mod_cast hd
  have g : (denom:ℤ) ≠ 0 := by exact_mod_cast hd.ne'
  have h₁ : ((a.low/denom:ℤ):ℝ)*denom ≤ a.low := by
    exact_mod_cast Int.ediv_mul_le a.low g
  have h₂ : (((-a.high)/denom:ℤ):ℝ)*denom ≤ -(a.high:ℝ) := by
    exact_mod_cast Int.ediv_mul_le (-a.high) g
  unfold Covers Acc.toZ
  simp only [Int.cast_neg]
  constructor
  · apply le_of_mul_le_mul_right _ hd'
    linarith only [h₁,h.1]
  · apply le_of_mul_le_mul_right _ hd'
    linarith only [h₂,h.2]

def powers (t : Row) (p : Z → ℤ) (z : Vars Z) : ℕ :=
  (p z.b).toNat^t.b * (p z.h).toNat^t.h * (p z.a).toNat^t.a *
  (p z.r).toNat^t.r * S^(21-degree t)

def coeff (t : Row) (z : Vars Z) : Z :=
  (powZ z.w t.w * powZ z.d t.d).times t.m

def single (t : Row) (z : Vars Z) : Acc :=
  let c := coeff t z
  let a := powers t Z.lo z
  let b := powers t Z.hi z
  ⟨c.lo.toNat*a, (-c.lo).toNat*b, c.hi.toNat*b, (-c.hi).toNat*a⟩

def sum (z : Vars Z) : List Row → Acc
  | [] => ⟨0,0,0,0⟩
  | t :: ts => (single t z).add (sum z ts)

def inputs (t : Rows.Table) (z : Vars Z) (s : Z) : Inputs :=
  ⟨z.r,s,(sum z t.r1).toZ,(sum z t.r2).toZ,(sum z t.r3).toZ,
    (sum z t.r4).toZ,(sum z t.r5).toZ⟩

def test (sg : ℤ) (u : CornerBatches.Cell) : Bool :=
  let z := FaceInputs.vars sg 2 u.2
  (inputs (if u.1 = 2 then Rows.One.table else Rows.Half.table)
    (if u.1 = 3 then z else Rows.opposite z) (FaceInputs.sqrtRadius 2 u.2)).check

def batch (sg : ℤ) (p : Cover.Plan) (i n : ℕ) : Bool :=
  (((CornerBatches.todo Cover.unitBox p).drop i).take n).all (test sg)


def Clean (z : Vars Z) := 0 ≤ z.r.lo ∧ 0 ≤ z.a.lo ∧ 0 ≤ z.h.lo ∧ 0 ≤ z.b.lo

theorem natural {z : Z} {v : ℝ} (hc : Covers z v) (h : 0 ≤ z.lo) :
    (z.lo.toNat:ℝ) ≤ (scale:ℝ)*v ∧ (scale:ℝ)*v ≤ z.hi.toNat := by
  have he : (z.lo.toNat:ℝ) = z.lo := by exact_mod_cast Int.toNat_of_nonneg h
  have hf : (z.hi:ℝ) ≤ z.hi.toNat := by exact_mod_cast Int.self_le_toNat z.hi
  exact ⟨he.le.trans hc.1,hc.2.trans hf⟩

theorem core {a b : ℕ} {v w : ℝ} {c : Z}
    (hv : Covers c v) (ha : (a:ℝ) ≤ w) (hb : w ≤ b) :
    BoundsAcc ⟨c.lo.toNat*a, (-c.lo).toNat*b, c.hi.toNat*b, (-c.hi).toNat*a⟩
      (v*w/denom) := by
  have hd : (denom:ℝ) ≠ 0 := by exact_mod_cast (by decide +kernel : denom ≠ 0)
  have hw : 0 ≤ w := le_trans (by positivity : (0:ℝ) ≤ a) ha
  have split (m : ℤ) : (m:ℝ) = m.toNat - ((-m).toNat:ℝ) := by
    exact_mod_cast (show m = (m.toNat:ℤ) - (-m).toNat by omega)
  have hl := mul_le_mul_of_nonneg_right hv.1 hw
  have hh := mul_le_mul_of_nonneg_right hv.2 hw
  rw [split c.lo] at hl
  rw [split c.hi] at hh
  unfold BoundsAcc Acc.low Acc.high
  push_cast
  rw [show (denom:ℝ)*(scale * (v*w/denom)) = (scale:ℝ)*v*w by field_simp]
  constructor
  · linarith only [hl,mul_le_mul_of_nonneg_left ha (Nat.cast_nonneg (α := ℝ) c.lo.toNat),
      mul_le_mul_of_nonneg_left hb (Nat.cast_nonneg (α := ℝ) (-c.lo).toNat)]
  · linarith only [hh,mul_le_mul_of_nonneg_left hb (Nat.cast_nonneg (α := ℝ) c.hi.toNat),
      mul_le_mul_of_nonneg_left ha (Nat.cast_nonneg (α := ℝ) (-c.hi).toNat)]


noncomputable def factorReal (x : Vars ℝ) (t : Row) :=
  (scale*x.b)^t.b * (scale*x.h)^t.h * (scale*x.a)^t.a * (scale*x.r)^t.r *
    (S:ℝ)^(21-degree t)

theorem powerBounds {x : Vars ℝ} {z : Vars Z} (hx : Inside x z) (hz : Clean z)
    (t : Row) :
    (powers t Z.lo z : ℝ) ≤ factorReal x t ∧ factorReal x t ≤ powers t Z.hi z := by
  obtain ⟨hr,ha,hh,hb⟩ := hz
  obtain ⟨hr,hr'⟩ := natural hx.r hr
  obtain ⟨ha,ha'⟩ := natural hx.a ha
  obtain ⟨hh,hh'⟩ := natural hx.h hh
  obtain ⟨hb,hb'⟩ := natural hx.b hb
  have br := le_trans (Nat.cast_nonneg _) hr
  have ba := le_trans (Nat.cast_nonneg _) ha
  have bh := le_trans (Nat.cast_nonneg _) hh
  have bb := le_trans (Nat.cast_nonneg _) hb
  unfold powers factorReal
  push_cast
  constructor <;> gcongr

theorem single_ok {x : Vars ℝ} {z : Vars Z} (hx : Inside x z) (hz : Clean z)
    (he : x.e = 1) (t : Row) (hd : degree t ≤ 21) :
    BoundsAcc (single t z) (t.exact x) := by
  have hc : Covers (coeff t z) ((t.m:ℝ)*(x.w^t.w*x.d^t.d)) :=
    ((pow_ok hx.w t.w).mul (pow_ok hx.d t.d)).times t.m
  obtain ⟨hl,hh⟩ := powerBounds hx hz t
  have h := core hc hl hh
  have hs : (scale:ℝ) = S := by norm_num [scale,S]
  have h0 : (S:ℝ) ≠ 0 := by norm_num [S]
  have h₁ : factorReal x t = (S:ℝ)^21*(x.b^t.b*x.h^t.h*x.a^t.a*x.r^t.r) := by
    have heq : (S:ℝ)^t.b*S^t.h*S^t.a*S^t.r*S^(21-degree t) = (S:ℝ)^21 := by
      rw [← pow_add,← pow_add,← pow_add,← pow_add]
      congr 1
      unfold degree at *
      omega
    unfold factorReal
    rw [hs,mul_pow,mul_pow,mul_pow,mul_pow,← heq]
    ring
  have h₂ : (t.m:ℝ)*(x.w^t.w*x.d^t.d)*factorReal x t / denom = t.exact x := by
    rw [h₁,Row.exact,he,one_pow,denom]
    push_cast
    field_simp
  rwa [h₂] at h


def fits (ts : List Row) := ∀ t ∈ ts, degree t ≤ 21

theorem sum_ok {x : Vars ℝ} {z : Vars Z} (hx : Inside x z) (hz : Clean z)
    (he : x.e = 1) {ts : List Row} (hd : fits ts) :
    BoundsAcc (sum z ts) (values x ts) := by
  induction ts with
  | nil => simp [BoundsAcc,Acc.low,Acc.high,sum,values]
  | cons t ts ih =>
    exact (single_ok hx hz he t (hd t List.mem_cons_self)).add
      (ih (fun a ha => hd a (List.mem_cons_of_mem _ ha)))

def sized (t : Rows.Table) := fits t.r1 ∧ fits t.r2 ∧ fits t.r3 ∧ fits t.r4 ∧ fits t.r5

def degrees (t : Rows.Table) :=
  [t.r1,t.r2,t.r3,t.r4,t.r5].all (fun l => l.all (fun q => decide (degree q ≤ 21)))

theorem sized_ok {t : Rows.Table} (h : degrees t = true) : sized t := by
  simpa [degrees,sized,fits,List.all_eq_true] using h

set_option maxRecDepth 8192 in
theorem oneSized : sized Rows.One.table := sized_ok (by decide +kernel)

set_option maxRecDepth 8192 in
theorem halfSized : sized Rows.Half.table := sized_ok (by decide +kernel)

theorem bounds {t : Rows.Table} {k R A H d W B n : ℝ} {z : Vars Z} {s : Z}
    (hm : t.Match k) (hd : sized t) (hz : Clean z)
    (hv : Inside ⟨R,A,H,1,d,W,B⟩ z) (hs : Covers s (Real.sqrt R))
    (hb : B^2=1/2) (hn : n^2=1-(R*A)^2) (hr : 0 < R) (ha : R*A < 1) (hp : 0 < R*A) :
    Bounds (inputs t z s) R (Slope.Q (R*A) n (R*H) (B+R*1) d W k) := by
  obtain ⟨h1,h2,h3,h4,h5⟩ := Expanded.coefficients (R*A) n (R*H) (B+R*1) d W k hn ha hp
  obtain ⟨g1,g2,g3,g4,g5⟩ := hm R A H 1 d W B hb
  unfold Bounds
  rw [h1,h2,h3,h4,h5,g1,g2,g3,g4,g5]
  simp only [mul_div_cancel_left₀ _ hr.ne']
  obtain ⟨d1,d2,d3,d4,d5⟩ := hd
  exact ⟨by rw [Real.sq_sqrt hr.le]; exact hv.r,hs,(sum_ok hv hz rfl d1).out,
    (sum_ok hv hz rfl d2).out,(sum_ok hv hz rfl d3).out,(sum_ok hv hz rfl d4).out,
    (sum_ok hv hz rfl d5).out⟩


theorem clean (sg : ℤ) (box : Cover.Box) : Clean (FaceInputs.vars sg 2 box) := by
  unfold Clean FaceInputs.vars FaceInputs.radial FaceInputs.coord FaceInputs.base
    FaceInputs.root FaceInputs.rootFloor
  simp only [show ¬ 2 < 2 by decide,show ¬ 2 = 0 by decide,show ¬ 2 = 1 by decide, ite_false]
  refine ⟨?_,?_,?_,?_⟩
  · exact Int.ediv_nonneg (by positivity) (by decide)
  · exact Int.ediv_nonneg (by positivity) (by decide)
  · exact Int.ediv_nonneg (by positivity) (by decide)
  · exact Int.natCast_nonneg _

theorem run {t : Rows.Table} {k : ℝ} {flip : Bool} {sg : ℤ} {i : ℕ} {box : Cover.Box}
    (hm : t.Match k) (hd : sized t)
    (hslope : Domain.slope true i = if flip then -k else k)
    (hc : (inputs t (if flip then Rows.opposite (FaceInputs.vars sg 2 box)
             else FaceInputs.vars sg 2 box) (FaceInputs.sqrtRadius 2 box)).check = true) :
    Domain.Test (Domain.face (sg:ℝ) 2) true i box := by
  refine Rescaled.test ?_ hc
  intro p hin hphys
  obtain ⟨hv,hs⟩ := FaceInputs.sound (sg := sg) (j := 2) hin
  let o := Domain.face (sg:ℝ) 2 p
  change Bounds _ _ (Slope.Q o.a o.n o.h o.b o.d o.W (Domain.slope true i))
  rw [hslope]
  cases flip with
  | false =>
    exact bounds (n := o.n) hm hd (clean sg box) hv hs Geometry.B₀_props.2
      hphys.2.2.2.1 (radius_pos hin hphys) hphys.2.1 hphys.1
  | true =>
    simp only [ite_true, opposite_slope]
    exact bounds (z := Rows.opposite (FaceInputs.vars sg 2 box)) (n := o.n) hm hd
      (clean sg box) (Rows.opposite_ok hv) hs Geometry.B₀_props.2
      hphys.2.2.2.1 (radius_pos hin hphys) hphys.2.1 hphys.1

open Cover CornerBatches

theorem atLeaf {sg : ℤ} {i : ℕ} {box : Box} (hc : test sg (i,box) = true) :
    CornerTables.rest (sg:ℝ) 2 i box := by
  rintro (rfl|rfl|rfl)
  · exact run (flip := true) Rows.One.correct oneSized rfl hc
  · exact run (flip := false) Rows.Half.correct halfSized rfl hc
  · exact run (flip := true) Rows.Half.correct halfSized (by norm_num [Domain.slope]) hc

theorem cover {sg : ℤ} (p : Plan) (b : Box)
    (ok : (todo b p).all (test sg) = true) :
    p.AtLeaves (CornerTables.rest sg 2) b := by
  induction p generalizing b with
  | ordinary i =>
    intro hi
    simp only [todo,hi,ite_true,List.all_cons,List.all_nil,Bool.and_true] at ok
    exact atLeaf ok hi
  | corner | collar => trivial
  | split i l r hl hr =>
    rw [todo,List.all_append,Bool.and_eq_true] at ok
    exact ⟨hl _ ok.1,hr _ ok.2⟩

#print axioms FivePairs.FaceSum.cover

end FivePairs.FaceSum
