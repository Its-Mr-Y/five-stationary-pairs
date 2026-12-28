module

public import Multiplicity
public import Sharpness
public import Endpoint

@[expose] public section

/-!
# Uniform multiplicity bound for the symmetric family

Projecting to X gives −C E² as determinant. The axis polynomial C has
at most one real root. A root of E that comes from a real stationary
pair must be below a/n. Viète's formula rules out three such roots
counted with multiplicity, since their average would be a/n.
-/

noncomputable section
namespace FivePairs.Symmetric
open Polynomial Cubic

def axis (a n l : ℝ) : ℝ[X] := X^3 + C (1-a*l)*X - C (n*l)
def height (a n l : ℝ) : ℝ[X] := C (a-l) - C a*X^2 - C (2*n)*X
def off (a n l : ℝ) : ℝ[X] := axis a n l + (C a*X + C n)*height a n l

def f (a n l : ℝ) : Coeff := ![axis a n l, 0, C a*X+C n, 0]
def g (a n l : ℝ) : Coeff := ![0, -height a n l, 0, 1]

theorem determinant (a n l : ℝ) :
    (bez (f a n l) (g a n l)).det = -(axis a n l * off a n l ^ 2) := by
  simp [Matrix.det_fin_three, bez, minor, f, g, off]
  ring

theorem axis_ne (a n l : ℝ) : axis a n l ≠ 0 := by
  intro h
  have hc := congrArg (fun p : ℝ[X] => p.coeff 3) h
  simp only [axis, coeff_sub, coeff_add, coeff_C_mul, coeff_X_pow, coeff_X, coeff_C, coeff_zero] at hc
  norm_num at hc

theorem axis_bound {a l : ℝ} (n : ℝ) (hal : a*l < 1) : (axis a n l).roots.card ≤ 1 := by
  apply roots_of_upward
  intro x _
  simp [axis, derivative_mul]
  linarith only [hal, sq_nonneg x]

theorem off_expand {a n : ℝ} (hn2 : n^2 = 1-a^2) (l : ℝ) :
    off a n l = C (n^2)*X^3 - C (3*a*n)*X^2 +
      C (1+a^2-2*a*l-2*n^2)*X + C (n*(a-2*l)) := by
  unfold off axis height
  rw [hn2]
  simp only [map_sub, map_mul, map_add, map_pow, map_one, map_ofNat]
  have h : C n^2 = 1-(C a)^2 := by rw [← map_pow, hn2, map_sub, map_one, map_pow]
  linear_combination -2*X*h

theorem off_top {a n : ℝ} (hn2 : n^2 = 1-a^2) (l : ℝ) : Slope.Top (off a n l) 3 (n^2) := by
  rw [off_expand hn2]
  open Slope.Top in
    simpa only [mul_one, add_zero, sub_zero, zero_add] using!
      (((((con (n^2)).mul (powX 3)).sub ((cx₂ (3*a*n)).raise (by decide : 2 < 3))).add
        ((cx (1+a^2-2*a*l-2*n^2)).raise (by decide : 1 < 3))).add
        ((con (n*(a-2*l))).raise (by decide : 0 < 3)))

theorem off_ne {a n : ℝ} (hn : 0 < n) (hn2 : n^2 = 1-a^2) (l : ℝ) : off a n l ≠ 0 := by
  intro h
  have hc := (off_top hn2 l).coeff
  rw [h, coeff_zero] at hc
  exact (pow_pos hn 2).ne hc

/-- Three real roots, counting multiplicity, cannot all lie below a/n. -/
theorem off_bound {a n : ℝ} (hn : 0 < n) (hn2 : n^2 = 1-a^2) (l : ℝ)
    (P : ℝ → Prop) [DecidablePred P]
    (hadm : ∀ x : ℝ, P x → (off a n l).IsRoot x → x < a/n) :
    ((off a n l).roots.filter P).card ≤ 2 := by
  have htop := off_top hn2 l
  have hdeg := natDegree_eq_of_le_of_coeff_ne_zero htop.bound (htop.coeff.trans_ne
    (pow_pos hn 2).ne')
  have hle := (card_roots' (off a n l)).trans hdeg.le
  by_contra! hbad
  have hlo : 3 ≤ ((off a n l).roots.filter P).card := hbad
  have he := Multiset.eq_of_le_of_card_le (Multiset.filter_le P (off a n l).roots)
    (hle.trans hlo)
  rw [he] at hlo
  have hcard := le_antisymm hle hlo
  have hs : (off a n l).Splits := splits_iff_card_roots.mpr (hcard.trans hdeg.symm)
  have hc : (off a n l).nextCoeff = -(3*a*n) := by
    unfold nextCoeff
    rw [hdeg, off_expand hn2]
    simp only [coeff_add, coeff_sub, coeff_C_mul, coeff_X_pow, coeff_X, coeff_C]
    norm_num
  have hv := hs.nextCoeff_eq_neg_sum_roots_mul_leadingCoeff
  rw [hc, leadingCoeff, hdeg, htop.coeff] at hv
  have hall (x : ℝ) (hx : x ∈ (off a n l).roots) : x < a/n :=
    hadm x (Multiset.filter_eq_self.mp he x hx) ((mem_roots (off_ne hn hn2 l)).mp hx)
  have hsum : (off a n l).roots.sum < 3*(a/n) := by
    obtain ⟨x,hx⟩ := Multiset.exists_mem_of_ne_zero
      (Multiset.card_pos.mp (show 0 < (off a n l).roots.card by omega))
    obtain ⟨m,hm⟩ := Multiset.exists_cons_of_mem hx
    rw [hm] at hall hcard ⊢
    have htail := m.sum_le_card_nsmul (a/n) fun z hz =>
      (hall z (Multiset.mem_cons_of_mem hz)).le
    have hm2 : m.card = 2 := by rw [Multiset.card_cons] at hcard; omega
    rw [hm2, two_nsmul] at htail
    rw [Multiset.sum_cons]
    linarith only [htail, hall x (Multiset.mem_cons_self _ _)]
  have hmul := mul_lt_mul_of_pos_left hsum (pow_pos hn 2)
  have hval : n^2 * (3*(a/n)) = 3*a*n := by field_simp
  linarith only [hmul, hv, hval]

/-- Every off-axis root in the support of a real pair lies strictly below a/n.
This holds also at the contact of the two branches. -/
theorem admissible {a n l x y : ℝ} (ha : 0 < a) (hn : 0 < n) (hl : 0 ≤ l)
    (hs : Construction.F a n l x y = 0 ∧ Construction.G a n l x y = 0)
    (he : (off a n l).IsRoot x) : x < a/n := by
  rw [lt_div_iff₀ hn]
  by_contra! hx
  have hx' : 0 < x := pos_of_mul_pos_left (ha.trans_le hx) hn.le
  have hneg : Construction.S a n l x < 0 := by
    unfold Construction.S
    linarith only [hx, hl, ha, mul_nonneg ha.le (sq_nonneg x)]
  have hE : Construction.E a n l x = 0 := by
    simpa [IsRoot, off, axis, height, Construction.E, Construction.C, Construction.S,
      map_ofNat] using he
  rcases (Construction.branches a n l x y).mp hs with ⟨_,hc⟩ | ⟨hy,_⟩
  · unfold Construction.E at hE
    rw [hc, zero_add] at hE
    exact (mul_neg_of_pos_of_neg (by positivity : 0 < a*x+n) hneg).ne hE
  · exact (sq_nonneg y).not_gt (hy.trans_lt hneg)

/-- When a*l ≥ 1 there can be no real contribution from the off-axis
factor. This covers even the opposite size ordering of the orbits. -/
theorem small_ratio {a n l x y : ℝ} (ha : 0 < a) (hn : 0 < n) (hn2 : n^2 = 1-a^2)
    (hs : Construction.F a n l x y = 0 ∧ Construction.G a n l x y = 0)
    (he : (off a n l).IsRoot x) : a*l < 1 := by
  have hE : Construction.E a n l x = 0 := by
    simpa [IsRoot, off, axis, height, Construction.E, Construction.C, Construction.S,
      map_ofNat] using he
  unfold Construction.E at hE
  have hne : a*x+n ≠ 0 := by
    intro h
    rw [h, zero_mul, add_zero] at hE
    unfold Construction.C at hE
    have hx : x*(x^2+1) = 0 := by linear_combination hE + l*h
    have hx0 := (mul_eq_zero.mp hx).resolve_right (by positivity)
    rw [hx0, mul_zero, zero_add] at h
    exact hn.ne' h
  have hS : 0 ≤ Construction.S a n l x := by
    rcases (Construction.branches a n l x y).mp hs with ⟨_,hc⟩ | ⟨hy,_⟩
    · rw [hc, zero_add] at hE
      exact ((mul_eq_zero.mp hE).resolve_left hne).ge
    · exact hy ▸ sq_nonneg y
  have hS' := mul_nonneg ha.le hS
  unfold Construction.S at hS'
  linarith only [hS', hn2, sq_pos_of_ne_zero hne]

/-- A divisor of the determinant with real roots supported on real stationary
pairs has at most five roots, with multiplicity. -/
theorem five_of_supported {a n l : ℝ} (ha : 0 < a) (hn : 0 < n) (hn2 : n^2 = 1-a^2)
    (hl : 0 ≤ l) (p : ℝ[X])
    (hd : p ∣ (bez (f a n l) (g a n l)).det)
    (hs : ∀ x ∈ p.roots, ∃ y : ℝ, Construction.F a n l x y = 0 ∧
      Construction.G a n l x y = 0) : p.roots.card ≤ 5 := by
  classical
  let P := fun x => ∃ y : ℝ, Construction.F a n l x y = 0 ∧ Construction.G a n l x y = 0
  have hne := mul_ne_zero (axis_ne a n l) (pow_ne_zero 2 (off_ne hn hn2 l))
  rw [determinant, dvd_neg] at hd
  have hc := Multiset.filter_le_filter P (roots.le_of_dvd hne hd)
  have hself : p.roots.filter P = p.roots := Multiset.filter_eq_self.mpr hs
  rw [hself, roots_mul hne, roots_pow, two_nsmul, Multiset.filter_add,
    Multiset.filter_add] at hc
  have hca := Multiset.card_le_card (Multiset.filter_le P (axis a n l).roots)
  apply (Multiset.card_le_card hc).trans
  rw [Multiset.card_add, Multiset.card_add]
  by_cases hal : a*l < 1
  · have hce := off_bound hn hn2 l P (by
      rintro x ⟨y,hxy⟩ he
      exact admissible ha hn hl hxy he)
    have hax := hca.trans (axis_bound n hal)
    omega
  · have hce : (off a n l).roots.filter P = 0 := by
      apply Multiset.filter_eq_nil.mpr
      rintro x hx ⟨y,hxy⟩
      exact hal (small_ratio ha hn hn2 hxy ((mem_roots (off_ne hn hn2 l)).mp hx))
    have hdeg : (axis a n l).natDegree ≤ 3 := by
      exact (((Slope.Top.powX 3).add ((Slope.Top.cx (1-a*l)).raise (by decide : 1 < 3))).sub
        ((Slope.Top.con (n*l)).raise (by decide : 0 < 3))).bound
    have hax := hca.trans ((card_roots' _).trans hdeg)
    rw [hce, Multiset.card_zero]
    omega

def orbit (a n h : ℝ) : LocalLength.Orbit := ⟨a,n,h,1,0,0⟩

section Bridge
variable {A : Type} [CommRing A] [Algebra ℝ A]

theorem f_eq (a n h : ℝ) (x y : A) :
    cubic x y (f a n (h^2)) = LocalLength.F (orbit a n h) x y := by
  simp [cubic, f, axis, LocalLength.F, orbit]
  ring

theorem g_eq (a n h : ℝ) (x y : A) :
    cubic x y (g a n (h^2)) = LocalLength.G (orbit a n h) x y := by
  simp [cubic, g, height, LocalLength.G, orbit, map_ofNat]
  ring
end Bridge

variable {ι : Type} [Fintype ι]

/-- The sum of the complex dimensions of all chosen distinct local cuts is at
most five, independently of the truncation order at each point. -/
theorem five_cuts {a n h : ℝ} (ha : 0 < a) (hn : 0 < n) (hn2 : n^2 = 1-a^2)
    (r s : ι → ℝ) (hinj : Function.Injective fun i => (r i,s i))
    (hf : ∀ i, Geometry.F a n h 1 0 0 (r i) (s i) = 0)
    (hg : ∀ i, Geometry.G a n h 1 0 0 (r i) (s i) = 0) (N : ι → ℕ) :
    ∑ i, Module.finrank ℂ (LocalLength.Cut (orbit a n h) (r i) (s i) (N i) ℂ) ≤ 5 := by
  let o := orbit a n h
  let B := fun i => LocalLength.Cut o (r i) (s i) (N i) ℝ
  let t : ∀ i, B i := fun i => LocalLength.x o (r i) (s i) (N i) ℝ
  let v : ∀ i, B i := fun i => LocalLength.y o (r i) (s i) (N i) ℝ
  let inst : ∀ i, Module.Finite ℝ (B i) :=
    fun i => LocalLength.finite_cut o (r i) (s i) (N i) ℝ
  let b := Module.finBasis ℝ (∀ i, B i)
  have ht : ∀ i, IsNilpotent (t i - algebraMap ℝ (B i) (r i)) :=
    fun i => ⟨N i, (LocalLength.cut_solution o (r i) (s i) (N i) ℝ).2.2.1⟩
  have hv : ∀ i, IsNilpotent (v i - algebraMap ℝ (B i) (s i)) :=
    fun i => ⟨N i, (LocalLength.cut_solution o (r i) (s i) (N i) ℝ).2.2.2⟩
  have gen := generated_product t v r s hinj ht hv
    (fun i => LocalLength.generated o (r i) (s i) (N i))
  obtain ⟨hsp,hsup⟩ := split_product_with_support b t r ht
  have hF : cubic t v (f a n (h^2)) = 0 := by
    rw [f_eq]
    funext i
    exact (LocalLength.cut_solution o (r i) (s i) (N i) ℝ).1
  have hG : cubic t v (g a n (h^2)) = 0 := by
    rw [g_eq]
    funext i
    exact (LocalLength.cut_solution o (r i) (s i) (N i) ℝ).2.1
  have hd := Presentation.char_dvd b t (powers v) _
    (relations t v _ _ hF hG) (Cubic.span t v gen _ hG 1 (by simp [g]))
  have hcard : (Algebra.leftMulMatrix b t).charpoly.roots.card ≤ 5 := by
    apply five_of_supported ha hn hn2 (sq_nonneg h) _ hd
    intro x hx
    obtain ⟨i,rfl⟩ := hsup x hx
    refine ⟨s i, ?_, ?_⟩
    · have he : Geometry.F a n h 1 0 0 (r i) (s i) =
          Construction.F a n (h^2) (r i) (s i) := by
        unfold Geometry.F Construction.F Construction.C
        ring
      exact he.symm.trans (hf i)
    · have he : Geometry.G a n h 1 0 0 (r i) (s i) =
          Construction.G a n (h^2) (r i) (s i) := by
        unfold Geometry.G Construction.G Construction.S
        ring
      exact he.symm.trans (hg i)
  have hbound : Module.finrank ℝ (∀ i, B i) ≤ 5 := by
    rw [Module.finrank_eq_card_basis b, ← Matrix.charpoly_natDegree_eq_dim
      (Algebra.leftMulMatrix b t), hsp.natDegree_eq_card_roots]
    exact hcard
  rw [Module.finrank_pi_fintype ℝ] at hbound
  exact (Finset.sum_le_sum (fun i _ => LocalLength.complex_le_real o (r i) (s i) (N i))).trans
    hbound

/-- A uniform bound in the symmetric family, for every obtuse angle and
every positive periapsis ratio h², counted with local complex multiplicity. -/
theorem five {a n h : ℝ} (ha : 0 < a) (hn : 0 < n) (hn2 : n^2 = 1-a^2)
    (r s : ι → ℝ) (hinj : Function.Injective fun i => (r i,s i))
    (hf : ∀ i, Geometry.F a n h 1 0 0 (r i) (s i) = 0)
    (hg : ∀ i, Geometry.G a n h 1 0 0 (r i) (s i) = 0) :
    ∑ i, LocalLength.lengthAt (orbit a n h) (r i) (s i) ≤ 5 := by
  have ha1 : a < 1 := by nlinarith [sq_pos_of_pos hn]
  choose N hN using fun i => LocalLength.stabilizes (orbit a n h) ha ha1 hn (r i) (s i)
  refine le_trans (le_of_eq ?_) (five_cuts ha hn hn2 r s hinj hf hg N)
  exact Finset.sum_congr rfl fun i _ => (hN i (N i) le_rfl).symm

#print axioms FivePairs.Symmetric.five

/-- Identify the endpoint computation with the common local length used in the bound. -/
theorem endpoint_length {s t h : ℝ} (hs : s^2 = 3) (ht : t^2 = 2) (hh : h^2 = 3*s/8) :
    LocalLength.lengthAt (orbit (5*s/9) (s*t/9) h) (t/4) 0 = 5 := by
  let o := orbit (5*s/9) (s*t/9) h
  have coe (z : ℝ) : algebraMap ℂ (Endpoint.Plane ℂ) (z : ℂ) =
      algebraMap ℝ (Endpoint.Plane ℂ) z :=
    (IsScalarTower.algebraMap_apply ℝ ℂ (Endpoint.Plane ℂ) z).symm
  have hid (N : ℕ) :
      Endpoint.supportIdeal (s : ℂ) (t : ℂ) N = LocalLength.I o (t/4) 0 N ℂ := by
    have ha : (5:ℂ)*s/9 = ↑(5*s/9) := by push_cast; rfl
    have hn : (s:ℂ)*t/9 = ↑(s*t/9) := by push_cast; rfl
    have hl : (3:ℂ)*s/8 = ↑(3*s/8) := by push_cast; rfl
    have hc : (t:ℂ)/4 = ↑(t/4) := by push_cast; rfl
    simp only [Endpoint.supportIdeal, LocalLength.I, Endpoint.F, Endpoint.G,
      LocalLength.F, LocalLength.G, o, orbit, hh, ha, hn, hl, hc, coe,
      Endpoint.U, Endpoint.V, LocalLength.U, LocalLength.V]
    simp only [map_mul, map_one, map_zero, map_sub, map_ofNat, sub_zero]
    congr 2
    · ring
    · congr 1
      ring
  let d := fun N => Module.finrank ℂ (LocalLength.Cut o (t/4) 0 N ℂ)
  have hlen (N : ℕ) (hN : 5 ≤ N) : d N = 5 := by
    have hs' : (s:ℂ)^2 = 3 := by rw [← Complex.ofReal_pow, hs]; norm_num
    have ht' : (t:ℂ)^2 = 2 := by rw [← Complex.ofReal_pow, ht]; norm_num
    have hc := Endpoint.trunc_length _ _ hs' ht' hN
    unfold Endpoint.Trunc at hc
    rw [hid] at hc
    exact hc
  have hb : ∀ z ∈ Set.range d, z ≤ 5 := by
    rintro _ ⟨N,rfl⟩
    exact (LocalLength.monotone_length o (t/4) 0 (le_max_left N 5)).trans
      (hlen _ (le_max_right N 5)).le
  change sSup (Set.range d) = 5
  exact le_antisymm (csSup_le (Set.range_nonempty d) hb)
    ((hlen 5 le_rfl).ge.trans (le_csSup ⟨5,hb⟩ (Set.mem_range_self 5)))

#print axioms FivePairs.Symmetric.endpoint_length

end FivePairs.Symmetric
