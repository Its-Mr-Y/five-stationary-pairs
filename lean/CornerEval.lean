module

public import KZero
public import Rescaled

@[expose] public section

/-!
# Exact corner-face certificates

The two E = −1 faces each have just one leaf with slope zero.
A common integer enclosure suffices for both signs. The rows here are
the first five groups at slope zero in `orbit-checks/cusp.txt`; the
polynomial identities against `KZero.lean` check the generated data.
-/

namespace FivePairs.CornerEval
open Rescaled

/-- Exponents R, A, H, E, d, W, B₀ followed by the numerator over 1024. -/
structure Row where
  r : ℕ
  a : ℕ
  h : ℕ
  e : ℕ
  d : ℕ
  w : ℕ
  b : ℕ
  m : ℤ

structure Vars (α : Type) where
  r : α
  a : α
  h : α
  e : α
  d : α
  w : α
  b : α

structure Inside (x : Vars ℝ) (z : Vars Z) : Prop where
  r : Covers z.r x.r
  a : Covers z.a x.a
  h : Covers z.h x.h
  e : Covers z.e x.e
  d : Covers z.d x.d
  w : Covers z.w x.w
  b : Covers z.b x.b

def fixed (m : ℤ) : Z := ⟨m*1073741824,m*1073741824⟩

theorem fixed_ok (m : ℤ) : Covers (fixed m) (m/1024) := by
  unfold Covers fixed scale
  push_cast
  constructor <;> linarith

def powZ (z : Z) : ℕ → Z
  | 0 => fixed 1024
  | k+1 => powZ z k * z

theorem pow_ok {z : Z} {x : ℝ} (h : Covers z x) (n : ℕ) : Covers (powZ z n) (x^n) := by
  induction n with
  | zero => simpa [powZ] using fixed_ok 1024
  | succ n ih => rw [powZ,pow_succ]; exact ih.mul h

def factor (u z : Z) (k : ℕ) := if k = 0 then u else u * powZ z k

theorem factor_ok {u z : Z} {x y : ℝ} (hx : Covers u x) (hy : Covers z y) (k : ℕ) :
    Covers (factor u z k) (x*y^k) := by
  unfold factor
  split
  · next he => simpa [he] using hx
  · exact hx.mul (pow_ok hy k)

def Row.window (t : Row) (z : Vars Z) : Z :=
  let u := factor (fixed t.m) z.b t.b
  let u := factor u z.w t.w
  let u := factor u z.d t.d
  let u := factor u z.e t.e
  let u := factor u z.h t.h
  let u := factor u z.a t.a
  factor u z.r t.r

noncomputable def Row.exact (t : Row) (x : Vars ℝ) : ℝ :=
  (t.m/1024)*x.b^t.b*x.w^t.w*x.d^t.d*x.e^t.e*x.h^t.h*x.a^t.a*x.r^t.r

theorem row_ok {x : Vars ℝ} {z : Vars Z} (h : Inside x z) (t : Row) :
    Covers (t.window z) (t.exact x) := by
  have h₁ := factor_ok (fixed_ok t.m) h.b t.b
  have h₂ := factor_ok h₁ h.w t.w
  have h₃ := factor_ok h₂ h.d t.d
  have h₄ := factor_ok h₃ h.e t.e
  have h₅ := factor_ok h₄ h.h t.h
  have h₆ := factor_ok h₅ h.a t.a
  exact factor_ok h₆ h.r t.r

def windows (z : Vars Z) : List Row → Z
  | [] => fixed 0
  | t::ts => t.window z + windows z ts

noncomputable def values (x : Vars ℝ) : List Row → ℝ
  | [] => 0
  | t::ts => t.exact x + values x ts

theorem windows_ok {x : Vars ℝ} {z : Vars Z} (h : Inside x z) (ts : List Row) :
    Covers (windows z ts) (values x ts) := by
  induction ts with
  | nil => simpa [values,windows] using fixed_ok 0
  | cons t ts ih => exact (row_ok h t).add ih

def rows1 : List Row := [
  ⟨0,1,0,0,0,0,1,-6144⟩, ⟨1,1,0,1,0,0,0,-6144⟩]

def rows2 : List Row := [
  ⟨5,3,2,0,2,0,0,-1024⟩, ⟨3,1,2,0,2,0,0,10240⟩, ⟨5,3,2,0,0,0,0,1024⟩,
  ⟨3,1,2,0,0,0,0,-5120⟩, ⟨2,2,0,0,0,0,0,7680⟩, ⟨3,2,0,1,0,0,1,26624⟩,
  ⟨4,2,0,2,0,0,0,13312⟩, ⟨0,0,0,0,0,0,0,1024⟩, ⟨1,0,0,1,0,0,1,-8192⟩,
  ⟨2,0,0,2,0,0,0,-4096⟩]

def rows3 : List Row := [
  ⟨4,3,2,0,1,1,0,2048⟩, ⟨2,1,2,0,1,1,0,-26624⟩, ⟨5,4,2,0,2,0,1,5120⟩,
  ⟨6,4,2,1,2,0,0,5120⟩, ⟨3,2,2,0,2,0,1,-19456⟩, ⟨4,2,2,1,2,0,0,-19456⟩,
  ⟨1,0,2,0,2,0,1,14336⟩, ⟨2,0,2,1,2,0,0,14336⟩, ⟨5,4,2,0,0,0,1,-7168⟩,
  ⟨6,4,2,1,0,0,0,-7168⟩, ⟨3,2,2,0,0,0,1,24576⟩, ⟨4,2,2,1,0,0,0,24576⟩,
  ⟨1,0,2,0,0,0,1,-5120⟩, ⟨2,0,2,1,0,0,0,-5120⟩, ⟨2,3,0,0,0,0,1,-8192⟩,
  ⟨3,3,0,1,0,0,0,-20480⟩, ⟨4,3,0,2,0,0,1,-36864⟩, ⟨5,3,0,3,0,0,0,-12288⟩,
  ⟨0,1,0,0,0,0,1,-4096⟩, ⟨1,1,0,1,0,0,0,8192⟩, ⟨2,1,0,2,0,0,1,36864⟩,
  ⟨3,1,0,3,0,0,0,12288⟩]

def rows4 : List Row := [
  ⟨2,1,2,0,0,2,0,16384⟩, ⟨5,4,2,0,1,1,1,-12288⟩, ⟨6,4,2,1,1,1,0,-12288⟩,
  ⟨3,2,2,0,1,1,1,47104⟩, ⟨4,2,2,1,1,1,0,47104⟩, ⟨1,0,2,0,1,1,1,-34816⟩,
  ⟨2,0,2,1,1,1,0,-34816⟩, ⟨7,4,4,0,4,0,0,-8192⟩, ⟨5,2,4,0,4,0,0,16384⟩,
  ⟨3,0,4,0,4,0,0,-8192⟩, ⟨7,4,4,0,2,0,0,12288⟩, ⟨5,2,4,0,2,0,0,-16384⟩,
  ⟨3,0,4,0,2,0,0,4096⟩, ⟨7,4,4,0,0,0,0,-4096⟩, ⟨5,2,4,0,0,0,0,8192⟩,
  ⟨6,5,2,0,2,0,0,-5632⟩, ⟨7,5,2,1,2,0,1,-14336⟩, ⟨8,5,2,2,2,0,0,-7168⟩,
  ⟨4,3,2,0,2,0,0,9216⟩, ⟨5,3,2,1,2,0,1,28672⟩, ⟨6,3,2,2,2,0,0,14336⟩,
  ⟨2,1,2,0,2,0,0,-3584⟩, ⟨3,1,2,1,2,0,1,-14336⟩, ⟨4,1,2,2,2,0,0,-7168⟩,
  ⟨6,5,2,0,0,0,0,11776⟩, ⟨7,5,2,1,0,0,1,38912⟩, ⟨8,5,2,2,0,0,0,19456⟩,
  ⟨4,3,2,0,0,0,0,-25088⟩, ⟨5,3,2,1,0,0,1,-100352⟩, ⟨6,3,2,2,0,0,0,-50176⟩,
  ⟨2,1,2,0,0,0,0,5120⟩, ⟨3,1,2,1,0,0,1,61440⟩, ⟨4,1,2,2,0,0,0,30720⟩,
  ⟨3,4,0,0,0,0,0,-1536⟩, ⟨4,4,0,1,0,0,1,2048⟩, ⟨5,4,0,2,0,0,0,9216⟩,
  ⟨6,4,0,3,0,0,1,16384⟩, ⟨7,4,0,4,0,0,0,4096⟩, ⟨1,2,0,0,0,0,0,5632⟩,
  ⟨2,2,0,1,0,0,1,6144⟩, ⟨3,2,0,2,0,0,0,-13312⟩, ⟨4,2,0,3,0,0,1,-32768⟩,
  ⟨5,2,0,4,0,0,0,-8192⟩, ⟨0,0,0,1,0,0,1,-8192⟩, ⟨1,0,0,2,0,0,0,4096⟩,
  ⟨2,0,0,3,0,0,1,16384⟩, ⟨3,0,0,4,0,0,0,4096⟩]

def rows5 : List Row := [
  ⟨5,4,2,0,0,2,1,4096⟩, ⟨6,4,2,1,0,2,0,4096⟩, ⟨3,2,2,0,0,2,1,-24576⟩,
  ⟨4,2,2,1,0,2,0,-24576⟩, ⟨1,0,2,0,0,2,1,20480⟩, ⟨2,0,2,1,0,2,0,20480⟩,
  ⟨7,4,4,0,3,1,0,40960⟩, ⟨5,2,4,0,3,1,0,-81920⟩, ⟨3,0,4,0,3,1,0,40960⟩,
  ⟨7,4,4,0,1,1,0,-32768⟩, ⟨5,2,4,0,1,1,0,40960⟩, ⟨3,0,4,0,1,1,0,-8192⟩,
  ⟨6,5,2,0,1,1,0,13312⟩, ⟨7,5,2,1,1,1,1,36864⟩, ⟨8,5,2,2,1,1,0,18432⟩,
  ⟨4,3,2,0,1,1,0,-10240⟩, ⟨5,3,2,1,1,1,1,-73728⟩, ⟨6,3,2,2,1,1,0,-36864⟩,
  ⟨2,1,2,0,1,1,0,-3072⟩, ⟨3,1,2,1,1,1,1,36864⟩, ⟨4,1,2,2,1,1,0,18432⟩,
  ⟨8,5,4,0,2,0,1,-28672⟩, ⟨9,5,4,1,2,0,0,-28672⟩, ⟨6,3,4,0,2,0,1,57344⟩,
  ⟨7,3,4,1,2,0,0,57344⟩, ⟨4,1,4,0,2,0,1,-28672⟩, ⟨5,1,4,1,2,0,0,-28672⟩,
  ⟨8,5,4,0,0,0,1,20480⟩, ⟨9,5,4,1,0,0,0,20480⟩, ⟨6,3,4,0,0,0,1,-36864⟩,
  ⟨7,3,4,1,0,0,0,-36864⟩, ⟨4,1,4,0,0,0,1,16384⟩, ⟨5,1,4,1,0,0,0,16384⟩,
  ⟨7,6,2,0,2,0,1,7680⟩, ⟨8,6,2,1,2,0,0,10752⟩, ⟨9,6,2,2,2,0,1,9216⟩,
  ⟨10,6,2,3,2,0,0,3072⟩, ⟨5,4,2,0,2,0,1,-8704⟩, ⟨6,4,2,1,2,0,0,-17920⟩,
  ⟨7,4,2,2,2,0,1,-27648⟩, ⟨8,4,2,3,2,0,0,-9216⟩, ⟨3,2,2,0,2,0,1,-5632⟩,
  ⟨4,2,2,1,2,0,0,3584⟩, ⟨5,2,2,2,2,0,1,27648⟩, ⟨6,2,2,3,2,0,0,9216⟩,
  ⟨1,0,2,0,2,0,1,6656⟩, ⟨2,0,2,1,2,0,0,3584⟩, ⟨3,0,2,2,2,0,1,-9216⟩,
  ⟨4,0,2,3,2,0,0,-3072⟩, ⟨7,6,2,0,0,0,1,-23040⟩, ⟨8,6,2,1,0,0,0,-48640⟩,
  ⟨9,6,2,2,0,0,1,-76800⟩, ⟨10,6,2,3,0,0,0,-25600⟩, ⟨5,4,2,0,0,0,1,29696⟩,
  ⟨6,4,2,1,0,0,0,93184⟩, ⟨7,4,2,2,0,0,1,190464⟩, ⟨8,4,2,3,0,0,0,63488⟩,
  ⟨3,2,2,0,0,0,1,-2560⟩, ⟨4,2,2,1,0,0,0,-52736⟩, ⟨5,2,2,2,0,0,1,-150528⟩,
  ⟨6,2,2,3,0,0,0,-50176⟩, ⟨1,0,2,0,0,0,1,-4096⟩, ⟨2,0,2,1,0,0,0,8192⟩,
  ⟨3,0,2,2,0,0,1,36864⟩, ⟨4,0,2,3,0,0,0,12288⟩, ⟨4,5,0,0,0,0,1,10240⟩,
  ⟨5,5,0,1,0,0,0,18432⟩, ⟨6,5,0,2,0,0,1,24576⟩, ⟨7,5,0,3,0,0,0,8192⟩,
  ⟨2,3,0,0,0,0,1,-12288⟩, ⟨3,3,0,1,0,0,0,-28672⟩, ⟨4,3,0,2,0,0,1,-49152⟩,
  ⟨5,3,0,3,0,0,0,-16384⟩, ⟨0,1,0,0,0,0,1,2048⟩, ⟨1,1,0,1,0,0,0,10240⟩,
  ⟨2,1,0,2,0,0,1,24576⟩, ⟨3,1,0,3,0,0,0,8192⟩]

def broad : Vars Z :=
  ⟨⟨0,68719476736⟩,⟨0,scale⟩,⟨0,scale⟩,⟨-scale,-scale⟩,⟨-scale,scale⟩,
    ⟨-scale,2*scale⟩,⟨769658139443,780653255721⟩⟩

def certificate : Inputs :=
  ⟨broad.r,⟨0,274877906945⟩,windows broad rows1,windows broad rows2,windows broad rows3,
    windows broad rows4,windows broad rows5⟩

set_option maxRecDepth 4096
set_option maxHeartbeats 2100000
theorem checked : certificate.check = true := by decide +kernel


theorem raw1_match (R A H E d W B : ℝ) :
    raw1 (R*A) (B+R*E) d (R*H) W =
    R * values ⟨R,A,H,E,d,W,B⟩ rows1 := by
  simp only [raw1, rows1, values, Row.exact, Int.cast_neg, Int.cast_ofNat]
  ring

theorem raw2_match (R A H E d W B : ℝ) (hb : B^2=1/2) :
    raw2 (R*A) (B+R*E) d (R*H) W =
    values ⟨R,A,H,E,d,W,B⟩ rows2 := by
  simp only [raw2, rows2, values, Row.exact, Int.cast_neg, Int.cast_ofNat]
  ring_nf
  simp only [hb]
  ring

theorem raw3_match (R A H E d W B : ℝ) (hb : B^2=1/2) :
    raw3 (R*A) (B+R*E) d (R*H) W =
    R * values ⟨R,A,H,E,d,W,B⟩ rows3 := by
  have hb3 : B^3=B/2 := by rw [pow_succ,hb]; ring
  simp only [raw3, rows3, values, Row.exact, Int.cast_neg, Int.cast_ofNat]
  ring_nf
  simp only [hb, hb3]
  ring

theorem raw4_match (R A H E d W B : ℝ) (hb : B^2=1/2) :
    raw4 (R*A) (B+R*E) d (R*H) W =
    R * values ⟨R,A,H,E,d,W,B⟩ rows4 := by
  have hb3 : B^3=B/2 := by rw [pow_succ,hb]; ring
  have hb4 : B^4=1/4 := by rw [pow_succ,hb3]; nlinarith
  simp only [raw4, rows4, values, Row.exact, Int.cast_neg, Int.cast_ofNat]
  ring_nf
  simp only [hb, hb3, hb4]
  ring

theorem raw5_match (R A H E d W B : ℝ) (hb : B^2=1/2) :
    raw5 (R*A) (B+R*E) d (R*H) W =
    R * values ⟨R,A,H,E,d,W,B⟩ rows5 := by
  have hb3 : B^3=B/2 := by rw [pow_succ,hb]; ring
  simp only [raw5, rows5, values, Row.exact, Int.cast_neg, Int.cast_ofNat]
  ring_nf
  simp only [hb, hb3]
  ring

/-- The verified rescaled enclosure applies to any orientation and
face at slope zero if the seven real inputs and square root are enclosed. -/
def enclose (z : Vars Z) (s : Z) : Inputs :=
  ⟨z.r,s,windows z rows1,windows z rows2,windows z rows3,windows z rows4,windows z rows5⟩

theorem bounds {R A H E d W B n : ℝ} {z : Vars Z} {s : Z}
    (hv : Inside ⟨R,A,H,E,d,W,B⟩ z) (hs : Covers s (Real.sqrt R))
    (hb : B^2=1/2) (hn : n^2=1-(R*A)^2)
    (hr : 0 < R) (ha : R*A < 1) (hp : 0 < R*A) :
    Bounds (enclose z s) R (Slope.Q (R*A) n (R*H) (B+R*E) d W 0) := by
  obtain ⟨h1,h2,h3,h4,h5⟩ := coefficients (R*A) n (R*H) (B+R*E) d W hn ha hp
  unfold Bounds
  rw [h1,h2,h3,h4,h5,raw1_match,raw2_match _ _ _ _ _ _ _ hb,
    raw3_match _ _ _ _ _ _ _ hb,raw4_match _ _ _ _ _ _ _ hb,raw5_match _ _ _ _ _ _ _ hb]
  simp only [mul_div_cancel_left₀ _ hr.ne']
  exact ⟨by rw [Real.sq_sqrt hr.le]; exact hv.r, hs, windows_ok hv rows1,
    windows_ok hv rows2, windows_ok hv rows3, windows_ok hv rows4, windows_ok hv rows5⟩

theorem unit_range {p : Cover.Point} (hp : Cover.Inside Cover.unitBox p) (j : ℕ) :
    0 ≤ p j ∧ p j ≤ 1 := by
  have h := hp j
  norm_num [Cover.unitBox,Cover.scale] at h
  constructor <;> linarith [h.1,h.2]

theorem base_range : 7/10 ≤ Geometry.B₀ ∧ Geometry.B₀ ≤ 71/100 := by
  obtain ⟨h₀,h₂⟩ := Geometry.B₀_props
  constructor <;> nlinarith

theorem chart_range {a h b v σ : ℝ} (hσ : σ=1 ∨ σ= -1)
    (hv : 0 ≤ v ∧ v ≤ 1) (ha : 0 < a ∧ a < 1) (hb : 0 ≤ b ∧ b ≤ 1) :
    let o := Domain.chart a h b v σ
    (-1 ≤ o.d ∧ o.d ≤ 1) ∧ (-1 ≤ o.W ∧ o.W ≤ 2) := by
  let C := Geometry.C v
  let S := Geometry.S v
  let z := Real.sqrt (1-b^2)
  let d := b*C+σ*z*S
  have hz : z^2 = 1-b^2 := Real.sq_sqrt (by nlinarith [hb.1,hb.2])
  have hc : C^2+S^2=1 := by unfold C S; rw [Geometry.circle]; ring
  have hs : σ^2=1 := by rcases hσ with hσ|hσ <;> rw [hσ] <;> norm_num
  have hid : d^2+(b*S-σ*z*C)^2 = 1 := by
    calc
      _ = (b^2+σ^2*z^2)*(C^2+S^2) := by unfold d; ring
      _ = 1 := by rw [hc,hs,hz]; ring
  have hd : -1 ≤ d ∧ d ≤ 1 := by
    constructor <;> nlinarith [sq_nonneg (b*S-σ*z*C)]
  have hC : 0 ≤ C ∧ C ≤ 1 := by
    unfold C Geometry.C
    constructor
    · exact div_nonneg (by nlinarith [hv.1,hv.2]) (by positivity)
    · exact (div_le_one (by positivity : 0 < 1+v^2)).mpr (by nlinarith)
  have hq0 : 0 ≤ (1-a)*b := mul_nonneg (sub_nonneg.mpr ha.2.le) hb.1
  have hq1 : (1-a)*b ≤ 1 := by nlinarith [ha.1,hb.1,hb.2]
  refine ⟨hd,?_⟩
  change -1 ≤ C - (1-a)*b*d ∧ C - (1-a)*b*d ≤ 2
  constructor <;> linarith [hC.1,hC.2,mul_le_mul_of_nonneg_left hd.1 hq0,
    mul_le_mul_of_nonneg_left hd.2 hq0]

/-- A single interval calculation covers the full E=−1 face. -/
theorem face_negative {σ : ℝ} (hσ : σ=1 ∨ σ= -1) :
    Domain.Test (Domain.face σ 3) true 0 Cover.unitBox := by
  refine test (w := certificate) ?_ checked
  intro p hp hphys
  let R := radius 3 p
  let A := p 1
  let H := p 2
  let B := Geometry.B₀
  let o := Domain.face σ 3 p
  have hR0 : 0 < R := radius_pos hp hphys
  have hR : R ≤ 1/16 := by
    unfold R radius
    norm_num
    linarith [(unit_range hp 0).2]
  have hb : 0 ≤ B+R*(-1) ∧ B+R*(-1) ≤ 1 := by
    unfold B
    constructor <;> linarith [base_range.1,base_range.2]
  obtain ⟨hd,hw⟩ := chart_range (a := R*A) (h := R*H) hσ (unit_range hp 4)
    ⟨hphys.1,hphys.2.1⟩ hb
  have ha : 0 ≤ A ∧ A ≤ 1 := unit_range hp 1
  have hh : 0 ≤ H ∧ H ≤ 1 := unit_range hp 2
  have hd' : -1 ≤ o.d ∧ o.d ≤ 1 := hd
  have hw' : -1 ≤ o.W ∧ o.W ≤ 2 := hw
  have hv : Inside ⟨R,A,H,-1,o.d,o.W,B⟩ broad := by
    have hb' : 7/10 ≤ B ∧ B ≤ 71/100 := base_range
    constructor <;> norm_num [Covers,broad,scale] <;>
      constructor <;> linarith only [hR0,hR,ha.1,ha.2,hh.1,hh.2,hd'.1,hd'.2,hw'.1,hw'.2,hb'.1,hb'.2]
  have hs : Covers ⟨0,274877906945⟩ (Real.sqrt R) := by
    have hsq : Real.sqrt R ≤ 1/4 := by nlinarith [Real.sq_sqrt hR0.le]
    norm_num [Covers,scale]
    linarith only [hsq]
  exact bounds (n := o.n) hv hs Geometry.B₀_props.2 hphys.2.2.2.1 hR0 hphys.2.1 hphys.1

open Cover

theorem corner3_verified :
    corner3.AtLeaves (Domain.Test (Domain.face (-1) 3) true) unitBox :=
  face_negative (Or.inr rfl)

theorem corner7_verified :
    corner7.AtLeaves (Domain.Test (Domain.face 1 3) true) unitBox :=
  face_negative (Or.inl rfl)

#print axioms FivePairs.CornerEval.corner3_verified
#print axioms FivePairs.CornerEval.corner7_verified

private theorem bez_signs (f g : Cubic.Coeff) :
    (Cubic.bez ![f 0, -f 1, f 2, -f 3] ![-g 0, g 1, -g 2, g 3]).det =
      (Cubic.bez f g).det := by
  rw [Matrix.det_fin_three,Matrix.det_fin_three]
  simp [Cubic.bez,Cubic.minor]
  ring

/-- The nonzero slopes occur in opposite pairs. Reversing the signs
of d and W lets a single coefficient proof cover both choices. -/
theorem opposite_slope (a n h b d W k : ℝ) :
    Slope.Q a n h b d W (-k) = Slope.Q a n h b (-d) (-W) k := by
  let f := Slope.first a n h b (-d) (-W) k
  let g := Slope.second a n h b (-d) (-W) k
  have hf : Slope.first a n h b d W (-k) = ![f 0, -f 1, f 2, -f 3] := by
    funext i
    fin_cases i <;> simp [f, Slope.first, map_add, map_sub]
    ring
  have hg : Slope.second a n h b d W (-k) = ![-g 0, g 1, -g 2, g 3] := by
    funext i
    fin_cases i <;> simp [g, Slope.second, map_add, map_sub] <;> ring
  unfold Slope.Q Slope.elim
  rw [hf,hg]
  rw [bez_signs]

end FivePairs.CornerEval
