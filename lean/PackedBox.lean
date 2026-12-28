module

public import PackedTensor
public import Box120

/-!
# End-to-end packed verification of the explicit box near 120°

All 7,260 parameter controls use the same interval enclosure for each
coefficient from Box120. This redundancy exercises the full array width
while keeping the connection to the exact degree-nine polynomial explicit.
-/

@[expose] public section
noncomputable section
namespace FivePairs.PackedBox

open Polynomial Bernstein Packed

def dims : List ℕ := [9,5,10,10]

/-- Six controls scaled by 4096. The negative chart flips the even indices. -/
def center (sgn : ℤ) : ℕ → ℤ
  | 0 => sgn*11232
  | 1 => 11634
  | 2 => sgn*7488
  | 3 => 78400
  | 4 => sgn*(-344064)
  | _ => 1032192

def initial (s : ℤ) (i : ℕ) := repeatLane 7260 (encode (center s i))

/-- 4096 × 28 × 3/250 = 1376.256, rounded up. Each bisection adds 5. -/
def error : ℕ := 1377

theorem positive_chart :
    verify 1 7260 error (initial 1) (fun i => initial 1 (i+1)) = true := by decide +kernel

theorem negative_chart :
    verify 1 7260 error (initial (-1)) (fun i => initial (-1) (i+1)) = true := by decide +kernel

#print axioms FivePairs.PackedBox.positive_chart
#print axioms FivePairs.PackedBox.negative_chart


def array (sgn : ℤ) (offset : ℕ) : Controls ℤ
  | [] => 0
  | j::_ => center sgn (j+offset)

theorem packed_eq (sgn : ℤ) (offset : ℕ) :
    words dims (array sgn offset) = fun i => initial sgn (i+offset) := by
  funext i
  rw [initial,repeated]
  rfl

private theorem constant_triangle (u x : ℝ) (i d : ℕ) :
    triangle (mix x) d (fun _ => u) i = u := by
  induction d generalizing i with
  | zero => rfl
  | succ d ih =>
    rw [successor,ih,ih]
    unfold mix
    ring

private theorem constant_tensor (ds : List ℕ) (u : ℝ) (x : Params) :
    tensor ds (fun _ => u) x = u := by
  induction ds generalizing x with
  | nil => rfl
  | cons d tail ih =>
    simp only [tensor,ih]
    exact constant_triangle _ _ _ _

private theorem uniform {P : Prop} (ds : List ℕ) (h : P) :
    Bernstein.all ds (fun _ => P) := (all_flat ds _).mpr (fun _ _ => h)

theorem valid_array (s : ℤ) (hs : s = 1 ∨ s = -1) (offset : ℕ) : valid dims (array s offset) := by
  intro j
  apply uniform dims (P := fits (center s (j+offset)))
  rcases hs with rfl | rfl <;> unfold center <;> split <;> norm_num [fits]

theorem center_error {a b c d e : ℝ}
    (ha : |a - (-3)| ≤ 3/250) (hb : |b - 175/64| ≤ 3/250)
    (hc : |c - 39/64| ≤ 3/250) (hd : |d - 5817/4096| ≤ 3/250)
    (he : |e - 351/256| ≤ 3/250)
    (s : ℤ) (hs : s = 1 ∨ s = -1) (i : ℕ) :
    |(center s i : ℝ) - signed 4096 a b c d e s i| ≤ (error : ℝ) := by
  simp only [abs_le] at ha hb hc hd he ⊢
  rcases i with (_|_|_|_|_|i) <;> rcases hs with rfl | rfl <;>
    norm_num [center,signed,error] <;> constructor <;> linarith

theorem checked {a b c d e : ℝ}
    (ha : |a - (-3)| ≤ 3/250) (hb : |b - 175/64| ≤ 3/250)
    (hc : |c - 39/64| ≤ 3/250) (hd : |d - 5817/4096| ≤ 3/250)
    (he : |e - 351/256| ≤ 3/250)
    (s : ℤ) (hs : s = 1 ∨ s = -1) :
    Checked dims (fun _ => 0) 4096 a b c d e s := by
  let table : ℕ → Controls ℝ := fun i _ => signed 4096 a b c d e s i
  apply checked_of_verify 1 dims _ _ _ _ _ _ _ _ table (array s 0) (array s 1) error
  · intro j _
    exact constant_tensor _ _ _
  · exact valid_array s hs 0
  · exact valid_array s hs 1
  · intro j _
    exact uniform dims (center_error ha hb hc hd he s hs (j+0))
  · intro j _
    exact uniform dims (center_error ha hb hc hd he s hs (j+1))
  · rw [packed_eq,packed_eq]
    rcases hs with rfl | rfl
    · exact positive_chart
    · exact negative_chart

theorem sufficient {a b c d e : ℝ}
    (ha : |a - (-3)| ≤ 3/250) (hb : |b - 175/64| ≤ 3/250)
    (hc : |c - 39/64| ≤ 3/250) (hd : |d - 5817/4096| ≤ 3/250)
    (he : |e - 351/256| ≤ 3/250) :
    ∀ t : ℝ, (quintic a b c d e).IsRoot t → 0 < (quintic a b c d e).derivative.eval t := by
  have h₁ := checked ha hb hc hd he 1 (Or.inl rfl)
  have h₂ := checked ha hb hc hd he (-1) (Or.inr rfl)
  norm_num only [Int.cast_one,Int.cast_neg] at h₁ h₂
  exact checked_upward (by norm_num) (fun _ => ⟨le_rfl,zero_le_one⟩) h₁ h₂

#print axioms FivePairs.PackedBox.sufficient

open Box120

variable {a n h b d w : ℝ}

theorem certified (H : Inside a n h b d w) : Slope.signTest (Slope.Q a n h b d w (1/2)) := by
  have h (i : ℕ) :
      |(Slope.Q a n h b d w (1/2)).coeff i - Example120.coefficients.coeff i| ≤ 3/250 := by
    have hh := (bounds H).diff.coeff i
    rw [coeff_sub] at hh
    exact hh.trans (by norm_num [radius])
  unfold Slope.signTest
  dsimp only
  apply sufficient
  · have := h 8
    norm_num [Example120.coefficients,projection,coeff_X_pow,coeff_C_mul,coeff_X,coeff_C] at this
    simpa using this
  · have := h 7
    norm_num [Example120.coefficients,projection,coeff_X_pow,coeff_C_mul,coeff_X,coeff_C] at this
    simpa using this
  · have := h 6
    norm_num [Example120.coefficients,projection,coeff_X_pow,coeff_C_mul,coeff_X,coeff_C] at this
    simpa using this
  · have := h 5
    norm_num [Example120.coefficients,projection,coeff_X_pow,coeff_C_mul,coeff_X,coeff_C] at this
    simpa using this
  · have := h 4
    norm_num [Example120.coefficients,projection,coeff_X_pow,coeff_C_mul,coeff_X,coeff_C] at this
    simpa using this

/-- The sum of the local complex lengths at real points is at most five
throughout this explicit, independently varying six-parameter box. -/
theorem five (H : Inside a n h b d w) {ι : Type} [Fintype ι]
    (x y : ι → ℝ) (hinj : Function.Injective fun i => (x i,y i)) :
    ∑ i, LocalLength.lengthAt ⟨a,n,h,b,d,w⟩ (x i) (y i) ≤ 5 := by
  have ha := abs_le.mp H.angle
  have hn := abs_le.mp H.normal
  have hs : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hr : 0 < Real.sqrt 3 := by positivity
  unfold radius at ha hn
  unfold n₀ at hn
  have hn' : 0 < n := by nlinarith only [hn.1,hs,hr]
  exact LocalLength.five ⟨a,n,h,b,d,w⟩ (show 0 < a by linarith) (show a < 1 by linarith)
    hn' (1/2) (certified H) x y hinj


#print axioms FivePairs.PackedBox.five

end FivePairs.PackedBox
