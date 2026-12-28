module

public import Geometry
public import Collar

@[expose] public section

/-!
# Scales in the near-opposition argument

Here h is the norm of the trace-free quadratic matrix and l is the square
root of the second periapsis distance. The small-h proof works directly
with n/R, so no fractional powers or numerical interval checks are needed.
-/

namespace FivePairs.Collar

/-- Scalar data derived from a normalized geometry in the collar. -/
structure Scales (ε n μ h ρ A : ℝ) : Prop where
  eps : 0 < ε
  eps_le : ε ≤ 0.00001
  normal : 0 < n
  normal_sq : n^2 ≤ 0.00002
  mid : 0 ≤ μ
  mid_le : μ ≤ n^2
  norm : 0 ≤ h
  rho : 0 ≤ ρ
  rho_sq : ρ^2 ≤ 2
  rho_small : h ≤ 0.02 → ρ ≤ 1.01
  force : h ≤ 0.0026 → 0.99 < A

/-- Exact parameter bounds for −1 < c ≤ −1+10⁻⁵, with a = −c. -/
theorem scales {a n l z k W μ h ρ A : ℝ}
    (ha : 1-0.00001 ≤ a) (ha' : a < 1) (hn : 0 < n) (hn2 : n^2 = 1-a^2)
    (hl : 0 < l) (hl' : l ≤ 1) (hz : z^2 ≤ 1) (hk : k^2 ≤ 1)
    (ho : (W-a*z*k)^2 = (1-z^2)*(1-k^2))
    (hm : μ = (1-a)*(1+l^2)/2)
    (hh : 0 ≤ h) (hh2 : h^2 = ((1+a)*(1-l^2)/2)^2 + 4*l^2*W^2)
    (hr : 0 ≤ ρ) (hr2 : ρ^2 = z^2 + (l*k)^2)
    (hf : 0 ≤ A) (hf2 : A^2 = (l^2*z)^2 + (l*k)^2) :
    Scales (1-a) n μ h ρ A := by
  have ha0 : 0 < a := by linarith
  have he := sub_pos.mpr ha'
  have he' : 1-a ≤ 0.00001 := by linarith
  have hl2 : l^2 ≤ 1 := by simpa using pow_le_pow_left₀ hl.le hl' 2
  have hmid : μ ≤ n^2 := by
    linarith only [hn2, hm, mul_nonneg he.le (sub_nonneg.mpr hl2), mul_pos he ha0]
  have hR : ρ^2 ≤ z^2 + k^2 := by
    linarith only [hr2, mul_le_mul_of_nonneg_right hl2 (sq_nonneg k)]
  have hd : (1+a)*(1-l^2)/2 ≤ h := by
    apply le_of_sq_le_sq _ hh
    linarith only [hh2, sq_nonneg (l*W)]
  have hw : 4*l^2*|W|^2 ≤ h^2 := by
    rw [sq_abs]
    linarith only [hh2, sq_nonneg ((1+a)*(1-l^2)/2)]
  have low : (2-0.00001)*(1-l^2) ≤ 2*h := by
    linarith only [hd, mul_le_mul_of_nonneg_right ha (sub_nonneg.mpr hl2)]
  obtain ⟨h₁,h₂⟩ := Geometry.axis_bounds ha' hz hk ho
  refine ⟨he, he', hn, ?_, ?_, hmid, hh, hr, by linarith, ?_, ?_⟩
  · linarith only [hn2, he', sq_nonneg (1-a)]
  · rw [hm]
    positivity
  · intro hs
    have hlb : 0.979 < l^2 := by linarith only [low, hs]
    have hwb : |W| ≤ 0.011 := by
      apply le_of_sq_le_sq _ (by norm_num)
      linarith only [hw, mul_le_mul_of_nonneg_right hlb.le (sq_nonneg |W|),
        pow_le_pow_left₀ hh hs 2]
    apply le_of_sq_le_sq _ (by norm_num)
    linarith only [hR, h₂, he', hwb]
  · intro hs
    have hlb : 0.997 < l^2 := by linarith only [low, hs]
    have hwb : |W| ≤ 0.0014 := by
      apply le_of_sq_le_sq _ (by norm_num)
      linarith only [hw, mul_le_mul_of_nonneg_right hlb.le (sq_nonneg |W|),
        pow_le_pow_left₀ hh hs 2]
    have hpow := pow_le_pow_left₀ (show (0:ℝ) ≤ 0.997 by norm_num) hlb.le 2
    have hfa : 0.997^2*(z^2+k^2) ≤ A^2 := by
      linarith only [hf2, mul_le_mul_of_nonneg_right hpow (sq_nonneg z),
        mul_le_mul_of_nonneg_right hlb.le (sq_nonneg k), sq_nonneg k]
    by_contra! hx
    linarith only [hfa, h₁, he', hwb, pow_le_pow_left₀ hf hx 2]

variable {ε n μ h ρ A R L : ℝ}

/-- The positive-eigenvalue case. -/
theorem large_estimates (s : Scales ε n μ h ρ A) (hh : 130*n^2 ≤ h) (hr : 0 ≤ R)
    (hl : 0 ≤ L) (hl2 : L^2 = h+μ+R^2) :
    0 < L ∧ R ≤ L ∧
    1.5*ε*R^2 + 3*n*ρ*R ≤ 0.134*L^2 ∧
    1.5*ε*R + 1.5*n*ρ ≤ 0.134*L := by
  have hh0 : 0 < h := lt_of_lt_of_le (by have := s.normal; positivity) hh
  have hl0 : 0 < L := by nlinarith only [hl, hl2, hh0, s.mid, sq_nonneg R]
  have hle : R ≤ L := le_of_sq_le_sq (by linarith only [hl2, hh0, s.mid]) hl
  have key : (1.5*n*ρ)^2 ≤ 0.1339^2 * h := by
    rcases le_total h 0.02 with hs | hs
    · have hρ := pow_le_pow_left₀ s.rho (s.rho_small hs) 2
      linarith only [mul_le_mul_of_nonneg_left hρ (sq_nonneg n), hh, sq_nonneg n]
    · linarith only [mul_le_mul_of_nonneg_left s.rho_sq (sq_nonneg n), s.normal_sq, hs]
  refine ⟨hl0, hle, ?_, ?_⟩
  · linarith only [key, sq_nonneg (0.1339*R - 1.5*n*ρ), hl2, s.mid, s.norm,
      mul_le_mul_of_nonneg_right s.eps_le (sq_nonneg R), sq_nonneg R]
  · have hnρ : 1.5*n*ρ ≤ 0.1339*L := by
      apply le_of_sq_le_sq _ (by positivity)
      linarith only [key, hl2, s.mid, sq_nonneg R]
    linarith only [hnρ, mul_le_mul_of_nonneg_right s.eps_le hr, hle, hr]

theorem small_force (s : Scales ε n μ h ρ A) (hh : h < 130*n^2) :
    0.99 < A ∧ ρ ≤ 1.01 ∧ h + μ ≤ 131*n^2 := by
  have hs : h ≤ 0.0026 := by linarith only [s.normal_sq, hh]
  exact ⟨s.force hs, s.rho_small (by linarith only [hs]), by linarith only [s.mid_le, hh]⟩

/-- Along the zero set of the directional derivative in the direction of A,
the radius is large enough to take L = R. -/
theorem small_estimates (s : Scales ε n μ h ρ A) (hh : h < 130*n^2) (hr : 0 ≤ R)
    (he : n*A ≤ (1+ε)*R^3 + 1.5*n*ρ*R^2 + (h+μ)*R) :
    0 < R ∧ n < 0.029*R ∧
    1.5*ε*R^2 + 3*n*ρ*R + (h+μ) ≤ 0.2*R^2 ∧
    1.5*ε*R + 1.5*n*ρ ≤ 0.045*R := by
  obtain ⟨hA, hρ, hμ⟩ := small_force s hh
  have hn := s.normal
  have hsmall : n < 0.029*R := by
    by_contra! hb
    have h3 := mul_le_mul_of_nonneg_right s.normal_sq hn.le
    have hR3 := pow_le_pow_left₀ (by positivity) hb 3
    have hR2 := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) hb 2) hn.le
    have hR1 := mul_le_mul_of_nonneg_right hb (sq_nonneg n)
    linarith only [he, mul_lt_mul_of_pos_left hA hn, h3, hR3, hR2, hR1, hn,
      mul_le_mul_of_nonneg_right s.eps_le (pow_nonneg hr 3),
      mul_le_mul_of_nonneg_right hρ (mul_nonneg hn.le (sq_nonneg R)),
      mul_le_mul_of_nonneg_right hμ hr]
  have hnr : n*ρ ≤ 0.029*R*1.01 :=
    mul_le_mul hsmall.le hρ s.rho (by positivity)
  refine ⟨by linarith only [hn,hsmall], hsmall, ?_, ?_⟩
  · linarith only [mul_le_mul_of_nonneg_right s.eps_le (sq_nonneg R),
      mul_le_mul_of_nonneg_right hnr hr, hμ, pow_le_pow_left₀ hn.le hsmall.le 2,
      sq_nonneg R]
  · linarith only [mul_le_mul_of_nonneg_right s.eps_le hr, hnr, hr]

#print axioms FivePairs.Collar.small_estimates
#print axioms FivePairs.Collar.scales
#print axioms FivePairs.Collar.large_estimates
end FivePairs.Collar
