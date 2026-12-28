module

public import Cubic
import Mathlib.RingTheory.Nilpotent.Basic

@[expose] public section

/-!
# Products of local intersection algebras

At each real point both coordinates differ from their real values by
nilpotents. Distinct pairs can be separated by powers of coordinate
differences even when their first coordinates coincide. The characteristic
polynomial of multiplication by the first coordinate splits over ℝ.
-/

noncomputable section
namespace FivePairs.Cubic
open Polynomial Matrix Presentation

variable {ι : Type} [Fintype ι] {B : ι → Type} [∀ i, CommRing (B i)] [∀ i, Algebra ℝ (B i)]

omit [Fintype ι] in
private theorem suppress (Q : (∀ i, B i) → Prop)
    (add : ∀ x y, Q x → Q y → Q (x+y))
    (smul : ∀ (r : ℝ) x, Q x → Q (algebraMap ℝ (∀ i, B i) r * x))
    (z : ∀ i, B i) (r : ι → ℝ)
    (nil : ∀ i, IsNilpotent (z i - algebraMap ℝ (B i) (r i)))
    (mulZ : ∀ x, Q x → Q (z*x)) {i j : ι} (hne : r i ≠ r j) :
    ∃ f : ∀ i, B i, IsUnit (f i) ∧ f j = 0 ∧ ∀ x, Q x → Q (f*x) := by
  let c := algebraMap ℝ (∀ i, B i)
  let d := z-c (r j)
  have hunit : IsUnit (d i) := by
    have hu := (isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr hne)).map (algebraMap ℝ (B i))
    have he : d i = algebraMap ℝ (B i) (r i-r j) + (z i-algebraMap ℝ (B i) (r i)) := by
      simp only [d, c, Pi.sub_apply, Pi.algebraMap_apply, map_sub]
      ring
    rw [he]
    exact (nil i).isUnit_add_left_of_commute hu (Commute.all _ _)
  obtain ⟨m,hm⟩ := nil j
  refine ⟨d^m, by rw [Pi.pow_apply]; exact hunit.pow m, ?_, ?_⟩
  · rw [Pi.pow_apply]
    exact hm
  · have h (x) (hx : Q x) : Q (d*x) := by
      rw [show d = z + c (-(r j)) by unfold d; rw [map_neg, sub_eq_add_neg], add_mul]
      exact add _ _ (mulZ x hx) (smul _ x hx)
    intro x hx
    suffices ∀ n : ℕ, Q (d^n*x) from this m
    intro n
    induction n with
    | zero => simpa using hx
    | succ n ih =>
      rw [pow_succ', mul_assoc]
      exact h _ ih

/-- Two generators for each local factor generate the product whenever
their pairs of residue values are distinct. -/
theorem generated_product (t v : ∀ i, B i) (r s : ι → ℝ)
    (hinj : Function.Injective fun i => (r i,s i))
    (ht : ∀ i, IsNilpotent (t i - algebraMap ℝ (B i) (r i)))
    (hv : ∀ i, IsNilpotent (v i - algebraMap ℝ (B i) (s i)))
    (gen : ∀ i, Generated (t i) (v i)) : Generated t v := by
  classical
  intro P constants add mulT mulV x
  let c := algebraMap ℝ (∀ i, B i)
  let Q := fun y : ∀ i, B i => ∀ a : ℝ, P (c a*y)
  have hadd : ∀ y z, Q y → Q z → Q (y+z) := by
    intro y z hy hz a
    rw [mul_add]
    exact add _ _ (hy a) (hz a)
  have hscale : ∀ (a : ℝ) y, Q y → Q (c a*y) := by
    intro a y hy b
    rw [← mul_assoc, ← map_mul]
    exact hy _
  have hmT : ∀ y, Q y → Q (t*y) := by
    intro y hy a
    rw [mul_left_comm]
    exact mulT _ (hy a)
  have hmV : ∀ y, Q y → Q (v*y) := by
    intro y hy a
    rw [mul_left_comm]
    exact mulV _ (hy a)
  have isolate (i : ι) (u : Finset ι) (hi : i ∉ u) :
      ∃ w : ∀ i, B i, Q w ∧ IsUnit (w i) ∧ ∀ j ∈ u, w j = 0 := by
    induction u using Finset.induction_on with
    | empty =>
      refine ⟨1,?_,isUnit_one,by simp⟩
      intro a
      rw [mul_one]
      exact constants a
    | @insert j u _ ih =>
      rw [Finset.mem_insert, not_or] at hi
      obtain ⟨w,hw,hwi,hw0⟩ := ih hi.2
      obtain ⟨f,hfi,hfj,hf⟩ : ∃ f : ∀ i, B i, IsUnit (f i) ∧ f j = 0 ∧
          ∀ z, Q z → Q (f*z) := by
        by_cases he : r i = r j
        · exact suppress Q hadd hscale v s hv hmV (fun h => hi.1 (hinj (Prod.ext he h)))
        · exact suppress Q hadd hscale t r ht hmT he
      refine ⟨f*w, hf _ hw, hfi.mul hwi, ?_⟩
      intro k hk
      rcases Finset.mem_insert.mp hk with rfl | hk
      · simp [hfj]
      · simp [hw0 k hk]
  have hsingle (i : ι) : Q (Pi.single i (x i)) := by
    obtain ⟨w,hw,hwi,hw0⟩ := isolate i (Finset.univ.erase i) (Finset.notMem_erase _ _)
    have zeroes : ∀ j, j ≠ i → w j = 0 :=
      fun j hj => hw0 j (Finset.mem_erase.mpr ⟨hj, Finset.mem_univ _⟩)
    let R := fun z : B i => ∃ y : ∀ i, B i, Q y ∧ (∀ j, j ≠ i → y j = 0) ∧ y i = w i*z
    have all : ∀ z, R z := by
      apply gen i R
      · intro a
        refine ⟨c a*w, hscale a w hw, ?_, ?_⟩
        · intro j hj; simp [zeroes j hj]
        · exact mul_comm _ _
      · intro u z hu hz
        obtain ⟨a,ha,ha0,hai⟩ := hu
        obtain ⟨b,hb,hb0,hbi⟩ := hz
        refine ⟨a+b, hadd _ _ ha hb, ?_, ?_⟩
        · intro j hj; simp [ha0 j hj, hb0 j hj]
        · rw [Pi.add_apply, hai, hbi, mul_add]
      · intro z hz
        obtain ⟨a,ha,ha0,hai⟩ := hz
        refine ⟨t*a, hmT _ ha, ?_, ?_⟩
        · intro j hj; simp [ha0 j hj]
        · rw [Pi.mul_apply, hai, mul_left_comm]
      · intro z hz
        obtain ⟨a,ha,ha0,hai⟩ := hz
        refine ⟨v*a, hmV _ ha, ?_, ?_⟩
        · intro j hj; simp [ha0 j hj]
        · rw [Pi.mul_apply, hai, mul_left_comm]
    obtain ⟨y,hy,hy0,hyi⟩ := all (↑hwi.unit⁻¹ * x i)
    rw [← mul_assoc, hwi.mul_val_inv, one_mul] at hyi
    have he : y = Pi.single i (x i) := by
      funext j
      by_cases h : j = i
      · subst j; simpa using hyi
      · rw [hy0 j h, Pi.single_eq_of_ne h]
    exact he ▸ hy
  have hsum (u : Finset ι) : Q (∑ i ∈ u, Pi.single i (x i)) := by
    induction u using Finset.induction_on with
    | empty =>
      intro a
      rw [Finset.sum_empty, mul_zero]
      simpa using constants 0
    | @insert i u hi ih =>
      rw [Finset.sum_insert hi]
      exact hadd _ _ (hsingle i) ih
  have he : (∑ i, Pi.single i (x i)) = x := by
    funext i
    rw [Finset.sum_apply, Finset.sum_eq_single i]
    · simp
    · intro j _ hj
      exact Pi.single_eq_of_ne (Ne.symm hj) _
    · simp
  have hP := hsum Finset.univ 1
  rwa [he, map_one, one_mul] at hP

variable {κ : Type} [Fintype κ] [DecidableEq κ]

/-- For an annihilating polynomial p, the characteristic polynomial divides
a power of p. The presentation matrix here is diagonal with entries p. -/
private theorem char_dvd_annihilator {A : Type} [CommRing A] [Algebra ℝ A]
    (b : Module.Basis κ ℝ A) (t : A) (p : ℝ[X]) (hp : aeval t p = 0) :
    (Algebra.leftMulMatrix b t).charpoly ∣ p ^ Fintype.card κ := by
  let M : Matrix κ κ ℝ[X] := Matrix.diagonal fun _ => p
  have hdet : M.det = p ^ Fintype.card κ := by simp [M, Matrix.det_diagonal]
  rw [← hdet]
  choose w hw using fun j => lift_poly b t (b j) p
  apply det_dvd M (D b t) 1 (Matrix.of fun i j => w j i) 1 0
  · rw [one_mul]
    apply Matrix.ext
    intro i j
    have h := congrFun (hw j) i
    by_cases he : i = j
    · subst i
      simpa [M, hp, coords, Matrix.mul_apply, mulVec, dotProduct] using h
    · simpa [M, he, hp, coords, Matrix.mul_apply, mulVec, dotProduct] using h
  · simp

theorem split_product_with_support (b : Module.Basis κ ℝ (∀ i, B i)) (t : ∀ i, B i) (r : ι → ℝ)
    (ht : ∀ i, IsNilpotent (t i - algebraMap ℝ (B i) (r i))) :
    (Algebra.leftMulMatrix b t).charpoly.Splits ∧
      ∀ x ∈ (Algebra.leftMulMatrix b t).charpoly.roots, ∃ i, r i = x := by
  classical
  choose m hm using fun i => show ∃ n : ℕ, (t i - algebraMap ℝ (B i) (r i))^n = 0 from ht i
  let p : ℝ[X] := ∏ i, (X-C (r i))^(m i)
  have hn : p ≠ 0 :=
    Finset.prod_ne_zero_iff.mpr fun _ _ => pow_ne_zero _ (X_sub_C_ne_zero _)
  have hs : p.Splits := Splits.prod fun _ _ => (Splits.X_sub_C _).pow _
  have h : aeval t p = 0 := by
    funext i
    change Pi.evalAlgHom ℝ B i (aeval t p) = 0
    rw [← aeval_algHom_apply]
    unfold p
    rw [map_prod]
    apply Finset.prod_eq_zero (Finset.mem_univ i)
    rw [map_pow, map_sub, aeval_X, aeval_C]
    exact hm i
  have hd := char_dvd_annihilator b t p h
  have hne := pow_ne_zero (Fintype.card κ) hn
  refine ⟨(hs.pow _).of_dvd hne hd, ?_⟩
  intro x hx
  have he := (mem_roots hne).mp (Multiset.mem_of_le (roots.le_of_dvd hne hd) hx)
  by_contra! hnot
  have hev : p.eval x ≠ 0 := by
    unfold p
    rw [eval_prod]
    apply Finset.prod_ne_zero_iff.mpr
    intro i _
    rw [eval_pow, eval_sub, eval_X, eval_C]
    exact pow_ne_zero _ (sub_ne_zero.mpr (hnot i).symm)
  exact (pow_ne_zero (Fintype.card κ) hev) (by rw [← eval_pow]; exact he)

theorem split_product (b : Module.Basis κ ℝ (∀ i, B i)) (t : ∀ i, B i) (r : ι → ℝ)
    (ht : ∀ i, IsNilpotent (t i - algebraMap ℝ (B i) (r i))) :
    (Algebra.leftMulMatrix b t).charpoly.Splits :=
  (split_product_with_support b t r ht).1

/-- Sum the dimensions of any finite family of real local intersection
algebras. Distinct projected values are unnecessary. -/
theorem product_bound [∀ i, Module.Finite ℝ (B i)]
    (t v : ∀ i, B i) (r s : ι → ℝ)
    (hinj : Function.Injective fun i => (r i,s i))
    (ht : ∀ i, IsNilpotent (t i - algebraMap ℝ (B i) (r i)))
    (hv : ∀ i, IsNilpotent (v i - algebraMap ℝ (B i) (s i)))
    (gen : ∀ i, Generated (t i) (v i))
    (f g : Coeff) (hf : ∀ i, cubic (t i) (v i) f = 0) (hg : ∀ i, cubic (t i) (v i) g = 0)
    (u : ℝ[X]) (hu : u * g 3 = 1) (hne : (bez f g).det ≠ 0) :
    ∑ i, Module.finrank ℝ (B i) ≤ (bez f g).det.roots.card := by
  let b := Module.finBasis ℝ (∀ i, B i)
  have vanish (p : Coeff) (h : ∀ i, cubic (t i) (v i) p = 0) : cubic t v p = 0 := by
    funext i
    change Pi.evalAlgHom ℝ B i (cubic t v p) = 0
    simp only [cubic, map_add, map_mul, map_pow, ← aeval_algHom_apply]
    exact h i
  rw [← Module.finrank_pi_fintype ℝ]
  exact projected b t v (generated_product t v r s hinj ht hv gen)
    (split_product b t r ht) f g (vanish f hf) (vanish g hg) u hu hne

#print axioms FivePairs.Cubic.product_bound
#print axioms FivePairs.Cubic.generated_product
#print axioms FivePairs.Cubic.split_product

end FivePairs.Cubic
