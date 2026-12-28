module

public import Mathlib.Analysis.Calculus.Deriv.Add
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Calculus.Deriv.Pow
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Order.IntermediateValue

@[expose] public section

/-!
Real algebra for the symmetric family in `review/extension.md`.
Here `l` denotes the second periapsis distance λ. The derivative in
`slope` holds λ fixed, even when its chosen value depends on the point.
-/

noncomputable section
namespace FivePairs.Construction

def S (a n l x : ℝ) := a - l - a * x ^ 2 - 2 * n * x
def C (a n l x : ℝ) := x ^ 3 + (1 - a * l) * x - n * l
def E (a n l x : ℝ) := C a n l x + (a * x + n) * S a n l x
def F (a n l x y : ℝ) := C a n l x + (a * x + n) * y ^ 2
def G (a n l x y : ℝ) := y * (y ^ 2 - S a n l x)
def L (a n x : ℝ) := a - a * x ^ 2 - 2 * n * x
def P (a n x : ℝ) := (1 + a ^ 2) * x ^ 3 + 3 * a * n * x ^ 2 + 3 * n ^ 2 * x - n * a

theorem branches (a n l x y : ℝ) :
    F a n l x y = 0 ∧ G a n l x y = 0 ↔
    (y = 0 ∧ C a n l x = 0) ∨ (y ^ 2 = S a n l x ∧ E a n l x = 0) := by
  unfold F G E
  rw [mul_eq_zero, sub_eq_zero]
  constructor
  · rintro ⟨hf, hy | hy⟩
    · exact Or.inl ⟨hy, by simpa [hy] using hf⟩
    · exact Or.inr ⟨hy, by rwa [hy] at hf⟩
  · rintro (⟨hy, hc⟩ | ⟨hy, he⟩)
    · exact ⟨by simp [hy, hc], Or.inl hy⟩
    · exact ⟨by rwa [hy], Or.inr hy⟩

theorem contact {a n : ℝ} (hn : n ^ 2 = 1 - a ^ 2) (x : ℝ) :
    S a n (L a n x) x = 0 ∧ C a n (L a n x) x = P a n x ∧
      E a n (L a n x) x = P a n x := by
  have hs : S a n (L a n x) x = 0 := by unfold S L; ring
  have hc : C a n (L a n x) x = P a n x := by
    unfold C L P
    linarith only [congrArg (fun u : ℝ => u * x) hn]
  exact ⟨hs, hc, by simp [E, hs, hc]⟩

theorem slope {a n : ℝ} (hn : n ^ 2 = 1 - a ^ 2) (x : ℝ) :
    deriv (E a n (L a n x)) x = (3 - a ^ 2) * x ^ 2 - 2 * a * n * x - n ^ 2 := by
  let l := L a n x
  have dx := hasDerivAt_id' x
  have dc := (((dx.pow 3).add (dx.const_mul (1 - a * l))).sub_const (n * l))
  have ds := (((dx.pow 2).const_mul a).const_sub (a - l)).sub (dx.const_mul (2 * n))
  have de := dc.add (((dx.const_mul a).add_const n).mul ds)
  change deriv (E a n l) x = _
  have d : HasDerivAt (E a n l) _ x := de
  rw [d.deriv]
  simp only [Pi.sub_apply, Pi.pow_apply, Nat.cast_ofNat, Nat.reduceSub, pow_one]
  unfold l L
  linarith only [hn]

theorem test_value {a n s : ℝ} (hn : n ^ 2 = 1 - a ^ 2) (hs : s ^ 2 = 3)
    (hd : s - a ≠ 0) :
    P a n (n / (s - a)) = n * (10 - 6 * s * a) / (s - a) ^ 3 := by
  apply (eq_div_iff (pow_ne_zero 3 hd)).mpr
  calc
    _ = n * (n ^ 2 * (1 + a ^ 2 - 3 * a * s + 3 * s ^ 2) - a * (s - a) ^ 3) := by
      unfold P
      field_simp
      ring
    _ = n * (10 - 6 * s * a + (s ^ 2 - 3) * (3 - a * s)) := by rw [hn]; ring
    _ = _ := by rw [hs]; ring

/-- The negative derivative used for the perturbation, assuming a positive root of P.
The condition 3sa < 5 uses s = √3. -/
theorem slope_neg {a n s x : ℝ} (ha : 0 < a) (hn : 0 < n) (hn2 : n ^ 2 = 1 - a ^ 2)
    (hs : 0 < s) (hs2 : s ^ 2 = 3) (hlt : 3 * s * a < 5)
    (hx : 0 < x) (hp : P a n x = 0) :
    deriv (E a n (L a n x)) x < 0 := by
  have hd : 0 < s - a := by
    by_contra! h
    have h' := mul_nonpos_of_nonpos_of_nonneg h (show 0 ≤ s + a by positivity)
    nlinarith only [h', hs2, hn2, sq_nonneg n]
  have hh : 0 < P a n (n / (s - a)) := by
    rw [test_value hn2 hs2 hd.ne']
    exact div_pos (mul_pos hn (by linarith)) (pow_pos hd _)
  let z := n / (s - a)
  have hz : 0 < z := div_pos hn hd
  have hxz : x < z := by
    by_contra! h
    have hdiff : 0 ≤ P a n x - P a n z := by
      have hf : P a n x - P a n z = (x - z) *
          ((1 + a ^ 2) * (x ^ 2 + x * z + z ^ 2) + 3 * a * n * (x + z) + 3 * n ^ 2) := by
        unfold P
        ring
      rw [hf]
      exact mul_nonneg (sub_nonneg.mpr h) (by positivity)
    rw [hp] at hdiff
    exact (not_lt_of_ge (sub_nonneg.mp hdiff)) hh
  have hx' : (s - a) * x - n < 0 := by
    rw [mul_comm]
    exact sub_neg.mpr ((lt_div_iff₀ hd).mp hxz)
  rw [slope hn2, show (3 - a ^ 2) * x ^ 2 - 2 * a * n * x - n ^ 2 =
      ((s - a) * x - n) * ((s + a) * x + n) by
        calc
          _ = (s ^ 2 - a ^ 2) * x ^ 2 - 2 * a * n * x - n ^ 2 := by rw [hs2]
          _ = _ := by ring]
  exact mul_neg_of_neg_of_pos hx' (by positivity)

/-- Existence of the initial contact before perturbing λ. -/
theorem initial_contact {a n s : ℝ} (ha : 0 < a) (hn : 0 < n) (hn2 : n ^ 2 = 1 - a ^ 2)
    (hs : 0 < s) (hs2 : s ^ 2 = 3) (hlt : 3 * s * a < 5) :
    ∃ x l : ℝ, 0 < x ∧ 0 < l ∧ l < a ∧ S a n l x = 0 ∧ C a n l x = 0 ∧
      E a n l x = 0 ∧ deriv (E a n l) x < 0 := by
  have hc : Continuous (P a n) := by unfold P; fun_prop
  have h0 : P a n 0 < 0 := by simpa [P] using neg_neg_of_pos (mul_pos hn ha)
  have h1 : 0 < P a n 1 := by
    unfold P
    nlinarith [mul_pos hn ha, sq_nonneg n, sq_nonneg a]
  obtain ⟨x, hx, hp⟩ := intermediate_value_Ioo (zero_le_one' ℝ) hc.continuousOn
    (show (0 : ℝ) ∈ Set.Ioo (P a n 0) (P a n 1) from ⟨h0, h1⟩)
  have hx0 := hx.1
  obtain ⟨hS, hC, hE⟩ := contact hn2 x
  rw [hp] at hC hE
  have hl : L a n x * (a * x + n) = x * (x ^ 2 + 1) := by
    unfold C at hC
    linarith only [hC]
  have hl0 : 0 < L a n x := pos_of_mul_pos_left (hl.symm ▸
    (show 0 < x * (x ^ 2 + 1) by positivity)) (by positivity)
  have hla : L a n x < a := by
    unfold L
    have hax : 0 < a * x ^ 2 := by positivity
    have hnx : 0 < 2 * n * x := by positivity
    linarith
  exact ⟨x, L a n x, hx0, hl0, hla, hS, hC, hE, slope_neg ha hn hn2 hs hs2 hlt hx0 hp⟩

section Endpoint

-- s = √3 and t = √2, so st = √6.
variable {s t : ℝ}

theorem endpoint_axis (hs : s ^ 2 = 3) (ht : t ^ 2 = 2) (x : ℝ) :
    C (5 * s / 9) (s * t / 9) (3 * s / 8) x =
      (x - t / 4) * ((x + t / 8) ^ 2 + 15 / 32) := by
  unfold C
  linarith only [congrArg (fun z : ℝ => z * x) hs, congrArg (fun z : ℝ => z * t) hs,
    congrArg (fun z : ℝ => z * x) ht, congrArg (fun z : ℝ => z * t) ht]

theorem endpoint_height (s : ℝ) (ht : t ^ 2 = 2) (x : ℝ) :
    S (5 * s / 9) (s * t / 9) (3 * s / 8) x =
      -s * (x - t / 4) * (20 * x + 13 * t) / 36 := by
  unfold S
  linarith only [congrArg (fun z : ℝ => z * s) ht]

theorem endpoint_factor (hs : s ^ 2 = 3) (ht : t ^ 2 = 2) (x : ℝ) :
    E (5 * s / 9) (s * t / 9) (3 * s / 8) x =
      2 / 27 * (x - t / 4) ^ 2 * (x - 7 * t) := by
  unfold E
  rw [endpoint_axis hs ht, endpoint_height s ht]
  calc
    _ = (x - t / 4) * ((x + t / 8) ^ 2 + 15 / 32 -
          s ^ 2 * (5 * x + t) * (20 * x + 13 * t) / 324) := by ring
    _ = (x - t / 4) * (2 / 27 * (x - t / 4) * (x - 7 * t)) := by
      rw [hs]
      congr 1
      linarith only [ht]
    _ = _ := by ring

/-- The real solution set at the endpoint. This does not count intersection multiplicity. -/
theorem endpoint_unique (hs : 0 < s) (ht : 0 < t) (hs2 : s ^ 2 = 3) (ht2 : t ^ 2 = 2)
    (x y : ℝ) :
    F (5 * s / 9) (s * t / 9) (3 * s / 8) x y = 0 ∧
    G (5 * s / 9) (s * t / 9) (3 * s / 8) x y = 0 ↔ x = t / 4 ∧ y = 0 := by
  rw [branches, endpoint_axis hs2 ht2, endpoint_height s ht2, endpoint_factor hs2 ht2]
  constructor
  · rintro (⟨hy, hc⟩ | ⟨hy, he⟩)
    · have hi : 0 < (x + t / 8) ^ 2 + 15 / 32 := by positivity
      exact ⟨sub_eq_zero.mp ((mul_eq_zero.mp hc).resolve_right hi.ne'), hy⟩
    · have hi : (2 : ℝ) / 27 ≠ 0 := by norm_num
      rcases mul_eq_zero.mp he with hx | hx
      · have hx' := sub_eq_zero.mp (sq_eq_zero_iff.mp ((mul_eq_zero.mp hx).resolve_left hi))
        rw [hx', sub_self] at hy
        exact ⟨hx', sq_eq_zero_iff.mp (by simpa using hy)⟩
      · rw [sub_eq_zero.mp hx] at hy
        have hneg : -s * (7 * t - t / 4) * (20 * (7 * t) + 13 * t) / 36 < 0 :=
          div_neg_of_neg_of_pos (mul_neg_of_neg_of_pos
            (mul_neg_of_neg_of_pos (neg_neg_of_pos hs) (by linarith)) (by positivity))
            (by norm_num)
        exact False.elim ((sq_nonneg y).not_gt (hy.trans_lt hneg))
  · rintro ⟨rfl, rfl⟩
    exact Or.inl ⟨rfl, by ring⟩

end Endpoint

#print axioms FivePairs.Construction.initial_contact
#print axioms FivePairs.Construction.endpoint_unique

end FivePairs.Construction
