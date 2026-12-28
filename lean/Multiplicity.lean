module

public import LocalLength
public import LocalProducts
import Mathlib.RingTheory.Nilpotent.Basic

/-! Total local complex intersection length at real solutions.
The dimensions are computed in the original coordinates x and y,
before projection. The power cutoffs stabilize and may be chosen separately.
-/

@[expose] public section
noncomputable section
namespace FivePairs.LocalLength
open Polynomial

variable (o : Orbit)
variable {ι : Type} [Fintype ι]

theorem cut_count (ha : 0 < o.a) (ha' : o.a < 1) (hn : 0 < o.n)
    (k : ℝ) (r s : ι → ℝ) (hinj : Function.Injective fun i => (r i,s i)) (N : ι → ℕ) :
    ∑ i, Module.finrank ℂ (Cut o (r i) (s i) (N i) ℂ) ≤
      (Slope.elim o.a o.n o.h o.b o.d o.W k).roots.card := by
  classical
  let B := fun i => Cut o (r i) (s i) (N i) ℝ
  let inst : ∀ i, Module.Finite ℝ (B i) := fun i => finite_cut o (r i) (s i) (N i) ℝ
  let u : ∀ i, B i := fun i => x o (r i) (s i) (N i) ℝ
  let w : ∀ i, B i := fun i => y o (r i) (s i) (N i) ℝ
  have hx (i : ι) : IsNilpotent (u i - algebraMap ℝ (B i) (r i)) :=
    ⟨N i,(cut_solution o (r i) (s i) (N i) ℝ).2.2.1⟩
  have hy (i : ι) : IsNilpotent (w i - algebraMap ℝ (B i) (s i)) :=
    ⟨N i,(cut_solution o (r i) (s i) (N i) ℝ).2.2.2⟩
  refine (Finset.sum_le_sum (s := Finset.univ)
    (fun i _ => complex_le_real o (r i) (s i) (N i))).trans ?_
  refine Cubic.product_bound (B := B) (fun i => proj o k (u i) (w i))
    (fun i => vert o (w i)) (fun i => o.n*(r i+k*s i)) (fun i => o.n*s i) ?_ ?_ ?_
    (fun i => turn o hn k (u i) (w i) (generated o (r i) (s i) (N i)))
    (Slope.first o.a o.n o.h o.b o.d o.W k) (Slope.second o.a o.n o.h o.b o.d o.W k) ?_ ?_
    _ (Slope.unit_lead ha o.n o.h o.b o.d o.W k) (Slope.nonzero ha ha' o.n o.h o.b o.d o.W k)
  · intro i j he
    apply hinj
    have hy' := mul_left_cancel₀ hn.ne' (Prod.mk.inj he).2
    have hx' := mul_left_cancel₀ hn.ne' (Prod.mk.inj he).1
    rw [hy', add_left_inj] at hx'
    exact Prod.ext hx' hy'
  · intro i
    let c := algebraMap ℝ (B i)
    have he : proj o k (u i) (w i) - c (o.n*(r i+k*s i)) =
        c o.n * ((u i-c (r i)) + c k * (w i-c (s i))) := by
      unfold proj c
      simp only [map_mul, map_add]
      ring
    rw [he]
    exact (Commute.all _ _).isNilpotent_mul_left
      ((Commute.all _ _).isNilpotent_add (hx i) ((Commute.all _ _).isNilpotent_mul_left (hy i)))
  · intro i
    rw [vert, map_mul, ← mul_sub]
    exact (Commute.all _ _).isNilpotent_mul_left (hy i)
  · intro i
    rw [first_eq, show F o (u i) (w i) = 0 from (cut_solution o _ _ _ ℝ).1, mul_zero]
  · intro i
    rw [second_eq, show G o (u i) (w i) = 0 from (cut_solution o _ _ _ ℝ).2.1, mul_zero]

def lengthAt (r s : ℝ) :=
  sSup (Set.range fun N => Module.finrank ℂ (Cut o r s N ℂ))

theorem monotone_length (r s : ℝ) :
    Monotone fun N => Module.finrank ℂ (Cut o r s N ℂ) := by
  intro i j hij
  have hi : I o r s j ℂ ≤ I o r s i ℂ := by
    apply Ideal.span_le.mpr
    simp only [Set.insert_subset_iff, Set.singleton_subset_iff, SetLike.mem_coe]
    refine ⟨Ideal.subset_span (by simp), Ideal.subset_span (by simp), ?_, ?_⟩
    · exact Ideal.mem_of_dvd _ (pow_dvd_pow _ hij) (Ideal.subset_span (by simp))
    · exact Ideal.mem_of_dvd _ (pow_dvd_pow _ hij) (Ideal.subset_span (by simp))
  let := finite_cut o r s j ℂ
  exact LinearMap.finrank_le_finrank_of_surjective (f := (Ideal.Quotient.factorₐ ℂ hi).toLinearMap)
    (Ideal.Quotient.factor_surjective hi)

theorem stabilizes (ha : 0 < o.a) (ha' : o.a < 1) (hn : 0 < o.n) (r s : ℝ) :
    ∃ M : ℕ, ∀ N ≥ M, Module.finrank ℂ (Cut o r s N ℂ) = lengthAt o r s := by
  let f := fun N => Module.finrank ℂ (Cut o r s N ℂ)
  have hb : BddAbove (Set.range f) := by
    refine ⟨9, ?_⟩
    rintro _ ⟨N,rfl⟩
    have h := cut_count o ha ha' hn 0 (fun _ : Unit => r) (fun _ => s)
      (fun _ _ _ => Subsingleton.elim _ _) (fun _ => N)
    have h' := h.trans ((Polynomial.card_roots' _).trans (Slope.leading _ _ _ _ _ _ _).bound)
    simpa [f] using h'
  obtain ⟨M,hM⟩ := Nat.sSup_mem (Set.range_nonempty f) hb
  refine ⟨M, fun N hN => le_antisymm (le_csSup hb (Set.mem_range_self N)) ?_⟩
  change sSup (Set.range f) ≤ f N
  exact hM.symm.le.trans (monotone_length o r s hN)

theorem sum_le (ha : 0 < o.a) (ha' : o.a < 1) (hn : 0 < o.n)
    (k : ℝ) (r s : ι → ℝ) (hinj : Function.Injective fun i => (r i,s i)) :
    ∑ i, lengthAt o (r i) (s i) ≤ (Slope.elim o.a o.n o.h o.b o.d o.W k).roots.card := by
  choose N hN using fun i => stabilizes o ha ha' hn (r i) (s i)
  refine le_trans (le_of_eq ?_) (cut_count o ha ha' hn k r s hinj N)
  exact Finset.sum_congr rfl fun i _ => (hN i (N i) le_rfl).symm

theorem five (ha : 0 < o.a) (ha' : o.a < 1) (hn : 0 < o.n)
    (k : ℝ) (sign : Slope.signTest (Slope.Q o.a o.n o.h o.b o.d o.W k))
    (r s : ι → ℝ) (hinj : Function.Injective fun i => (r i,s i)) :
    ∑ i, lengthAt o (r i) (s i) ≤ 5 :=
  (sum_le o ha ha' hn k r s hinj).trans (Slope.five_roots ha ha' _ _ _ _ _ _ sign)

#print axioms FivePairs.LocalLength.stabilizes
#print axioms FivePairs.LocalLength.five
end FivePairs.LocalLength
