module

public import CornerEval

@[expose] public section

/-!
# Bounds for the coordinates of a rescaled box

Convert the dyadic endpoints of a box to the 2⁻⁴⁰ grid used by
`review/FixedReplay.cs`. Division and square root are rounded outwards.
The signed integer `sg` selects the orientation, normally +1 or −1.
-/

namespace FivePairs.FaceInputs
open Rescaled CornerEval

def one : Z := ⟨scale, scale⟩

def rootFloor (u : ℤ) : ℤ := (u.toNat * scale.toNat).sqrt

def root (u : Z) : Z := ⟨rootFloor u.lo, rootFloor u.hi + 1⟩

def base : Z := root ⟨scale / 2, scale / 2⟩

/-- Denominators here represent 1 + t². For a negative numerator the
lower bound uses the smaller denominator. -/
def lower (u : ℤ) (z : Z) : ℤ :=
  (u * scale) / (if 0 ≤ u then z.hi else max scale z.lo)

def ratio (u z : Z) : Z := ⟨lower u.lo z, -lower (-u.hi) z⟩

def coord (w : Cover.Range) (d : ℤ) : Z :=
  ⟨(w.lo : ℤ) / (1024*d), -((-(w.hi : ℤ)) / (1024*d))⟩

def radial (j : ℕ) (box : Cover.Box) : Z :=
  coord (box 0) (if j < 2 then 32 else 16)

def sqrtRadius (j : ℕ) (box : Cover.Box) : Z := root (radial j box)

def vars (sg : ℤ) (j : ℕ) (box : Cover.Box) : Vars Z :=
  let R := radial j box
  let A := if j = 0 then one else coord (box 1) 1
  let H := if j = 1 then one else coord (box 2) 1
  let E := if j = 2 then one else if j = 3 then one.times (-1)
    else (coord (box 3) 1).times 2 - one
  let y := coord (box 4) 1
  let b := base + R*E
  let C := ratio (one - y*y) (one + y*y)
  let S := ratio (y.times 2) (one + y*y)
  let d := b*C + S.times sg * root (one - b*b)
  let W := C - b*d*(one - R*A)
  ⟨R,A,H,E,d,W,base⟩

noncomputable def exactVars (σ : ℝ) (j : ℕ) (p : Cover.Point) : Vars ℝ :=
  let o := Domain.face σ j p
  ⟨radius j p, if j = 0 then 1 else p 1, if j = 1 then 1 else p 2,
    if j = 2 then 1 else if j = 3 then -1 else 2*p 3 - 1, o.d, o.W, Geometry.B₀⟩

variable {u z : Z} {x y : ℝ}

theorem one_ok : Covers one 1 := by norm_num [Covers,one,scale]

private theorem rootFloor_ok (v : ℤ) :
    (rootFloor v : ℝ)^2 ≤ max (v:ℝ) 0 * scale ∧
    max (v:ℝ) 0 * scale ≤ ((rootFloor v:ℝ)+1)^2 := by
  let m := v.toNat * scale.toNat
  have h : (m:ℤ) = max v 0 * scale := by
    unfold m
    rw [Nat.cast_mul,Int.toNat_eq_max,Int.toNat_eq_max,max_eq_left (by decide : 0 ≤ scale)]
  have h₁ : (rootFloor v)^2 ≤ (m:ℤ) := by
    change (m.sqrt : ℤ)^2 ≤ (m:ℤ)
    rw [sq]
    exact_mod_cast Nat.sqrt_le m
  have h₂ : (m:ℤ) ≤ (rootFloor v+1)^2 := by
    change (m:ℤ) ≤ ((m.sqrt:ℤ)+1)^2
    rw [sq]
    exact_mod_cast (show m ≤ (m.sqrt+1)*(m.sqrt+1) from (Nat.lt_succ_sqrt m).le)
  rw [h] at h₁ h₂
  constructor <;> [exact_mod_cast h₁; exact_mod_cast h₂]

theorem root_ok (h : Covers u x) : Covers (root u) (Real.sqrt x) := by
  have he : ((scale:ℝ)*Real.sqrt x)^2 = max ((scale:ℝ)*x) 0 * scale := by
    rw [mul_pow,Real.sq_sqrt']
    rcases le_total 0 x with hx|hx
    · rw [max_eq_left hx,max_eq_left (mul_nonneg positive.le hx)]
      ring
    · rw [max_eq_right hx,max_eq_right (mul_nonpos_of_nonneg_of_nonpos positive.le hx)]
      ring
  change (rootFloor u.lo : ℝ) ≤ (scale:ℝ)*Real.sqrt x ∧
    (scale:ℝ)*Real.sqrt x ≤ ((rootFloor u.hi+1:ℤ):ℝ)
  rw [Int.cast_add,Int.cast_one]
  constructor
  · apply le_of_sq_le_sq _ (mul_nonneg positive.le (Real.sqrt_nonneg _))
    rw [he]
    exact (rootFloor_ok u.lo).1.trans (mul_le_mul_of_nonneg_right (max_le_max_right _ h.1) positive.le)
  · apply le_of_sq_le_sq _ (by unfold rootFloor; positivity)
    rw [he]
    exact (mul_le_mul_of_nonneg_right (max_le_max_right _ h.2) positive.le).trans
      (rootFloor_ok u.hi).2

theorem base_ok : Covers base Geometry.B₀ := by
  rw [← Real.sqrt_sq Geometry.B₀_props.1.le, Geometry.B₀_props.2]
  apply root_ok
  norm_num [Covers,scale]

theorem coord_ok {box : Cover.Box} {p : Cover.Point} (hin : Cover.Inside box p)
    (i : ℕ) (d : ℤ) (hd : 0 < d) : Covers (coord (box i) d) (p i/d) := by
  have hn : (1024:ℤ)*d ≠ 0 := by positivity
  have hp : 0 < (d:ℝ) := by exact_mod_cast hd
  have lo := Int.ediv_mul_le ((box i).lo : ℤ) hn
  have hi := Int.ediv_mul_le (-(box i).hi : ℤ) hn
  have lo' : ((coord (box i) d).lo : ℝ)*(1024*d) ≤ (box i).lo := by
    unfold coord
    exact_mod_cast lo
  have hi' : ((box i).hi : ℝ) ≤ ((coord (box i) d).hi : ℝ)*(1024*d) := by
    have h : ((box i).hi : ℤ) ≤ (coord (box i) d).hi * (1024*d) := by
      unfold coord
      simp only [neg_mul]
      linarith only [hi]
    exact_mod_cast h
  have h := hin i
  unfold Covers
  rw [← mul_div_assoc,le_div_iff₀ hp,div_le_iff₀ hp]
  norm_num [Cover.scale,scale] at h ⊢
  constructor <;> linarith only [lo',hi',h.1,h.2]

private theorem lower_ok {v : ℤ} (hx : (v:ℝ) ≤ (scale:ℝ)*x)
    (hz : Covers z y) (hy : 1 ≤ y) : (lower v z:ℝ) ≤ (scale:ℝ)*(x/y) := by
  let w := if 0 ≤ v then z.hi else max scale z.lo
  have hb : (scale:ℝ) ≤ (scale:ℝ)*y := le_mul_of_one_le_right positive.le hy
  have hw : 0 < (w:ℝ) ∧ (v:ℝ)*(scale*y) ≤ (v:ℝ)*w := by
    unfold w
    split
    · rename_i hv
      exact ⟨positive.trans_le (hb.trans hz.2),
        mul_le_mul_of_nonneg_left hz.2 (by exact_mod_cast hv)⟩
    · rename_i hv
      rw [Int.cast_max]
      exact ⟨lt_of_lt_of_le positive (le_max_left _ _),
        mul_le_mul_of_nonpos_left (max_le hb hz.1) (by exact_mod_cast (le_of_not_ge hv))⟩
  have wn : w ≠ 0 := by exact_mod_cast hw.1.ne'
  have hn : ((lower v z:ℝ)*w) ≤ (v:ℝ)*scale := by
    change ((v*scale/w:ℤ):ℝ)*w ≤ (v:ℝ)*scale
    exact_mod_cast Int.ediv_mul_le (v*scale) wn
  have hp : 0 < y := zero_lt_one.trans_le hy
  rw [← mul_div_assoc,le_div_iff₀ hp]
  apply le_of_mul_le_mul_right _ hw.1
  linarith only [mul_le_mul_of_nonneg_right hn hp.le,hw.2,mul_le_mul_of_nonneg_right hx hw.1.le]

theorem ratio_ok (hu : Covers u x) (hz : Covers z y) (hy : 1 ≤ y) :
    Covers (ratio u z) (x/y) := by
  refine ⟨lower_ok hu.1 hz hy,?_⟩
  have hn : ((-u.hi:ℤ):ℝ) ≤ (scale:ℝ)*(-x) := by
    rw [Int.cast_neg,mul_neg]
    exact neg_le_neg hu.2
  have hs := lower_ok hn hz hy
  change (scale:ℝ)*(x/y) ≤ ((-lower (-u.hi) z : ℤ):ℝ)
  rw [Int.cast_neg]
  rw [neg_div,mul_neg] at hs
  linarith only [hs]

theorem C_ok (hu : Covers u x) :
    Covers (ratio (one-u*u) (one+u*u)) (Geometry.C x) := by
  unfold Geometry.C
  rw [sq]
  exact ratio_ok (one_ok.sub (hu.mul hu)) (one_ok.add (hu.mul hu))
    (le_add_of_nonneg_right (mul_self_nonneg _))

theorem S_ok (hu : Covers u x) :
    Covers (ratio (u.times 2) (one+u*u)) (Geometry.S x) := by
  unfold Geometry.S
  rw [sq]
  exact ratio_ok (by simpa using hu.times 2) (one_ok.add (hu.mul hu))
    (le_add_of_nonneg_right (mul_self_nonneg _))

theorem sound {sg : ℤ} {j : ℕ} {box : Cover.Box} {p : Cover.Point}
    (hin : Cover.Inside box p) :
    Inside (exactVars (sg:ℝ) j p) (vars sg j box) ∧
    Covers (sqrtRadius j box) (Real.sqrt (radius j p)) := by
  have hc (i : ℕ) : Covers (coord (box i) 1) (p i) := by
    simpa only [Int.cast_one,div_one] using coord_ok hin i 1 (by decide)
  have hr : Covers (radial j box) (radius j p) := by
    unfold radial radius
    split
    · simpa using coord_ok hin 0 32 (by decide)
    · simpa using coord_ok hin 0 16 (by decide)
  have ha : Covers (if j = 0 then one else coord (box 1) 1)
      (if j = 0 then 1 else p 1) := by split <;> [exact one_ok; exact hc _]
  have hh : Covers (if j = 1 then one else coord (box 2) 1)
      (if j = 1 then 1 else p 2) := by split <;> [exact one_ok; exact hc _]
  have he : Covers (if j = 2 then one else if j = 3 then one.times (-1)
      else (coord (box 3) 1).times 2 - one)
      (if j = 2 then 1 else if j = 3 then -1 else 2*p 3-1) := by
    split
    · exact one_ok
    split
    · simpa using one_ok.times (-1)
    · simpa using ((hc 3).times 2).sub one_ok
  have hb := base_ok.add (hr.mul he)
  have hC := C_ok (hc 4)
  have hS := S_ok (hc 4)
  have hd := (hb.mul hC).add (((hS.times sg).mul (root_ok (one_ok.sub (hb.mul hb)))))
  rw [mul_right_comm (sg:ℝ),← sq] at hd
  have hw := hC.sub ((hb.mul hd).mul (one_ok.sub (hr.mul ha)))
  rw [mul_comm (_*_) (1-_),← mul_assoc] at hw
  exact ⟨⟨hr,ha,hh,he,hd,hw,base_ok⟩,root_ok hr⟩

/-- One Boolean check suffices for any slope-zero leaf on any face. -/
theorem test_zero {sg : ℤ} {j : ℕ} {box : Cover.Box}
    (hc : (enclose (vars sg j box) (sqrtRadius j box)).check = true) :
    Domain.Test (Domain.face (sg:ℝ) j) true 0 box := by
  refine Rescaled.test ?_ hc
  intro p hin hphys
  obtain ⟨hv,hs⟩ := sound (sg := sg) (j := j) hin
  exact CornerEval.bounds (n := (Domain.face (sg:ℝ) j p).n) hv hs Geometry.B₀_props.2
    hphys.2.2.2.1 (radius_pos hin hphys) hphys.2.1 hphys.1

#print axioms FivePairs.FaceInputs.sound
#print axioms FivePairs.FaceInputs.test_zero

end FivePairs.FaceInputs
