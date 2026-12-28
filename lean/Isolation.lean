module

public import GermTotal

/-! Finite length implies actual isolation among nearby complex zeros.
All equality-of-germ arguments take place in the neighborhood of the
specified real stationary pair, embedded into the complex plane. -/
@[expose] public section
noncomputable section
namespace FivePairs.StationaryLength
open Geometry Domain AnalyticGerm Filter Topology

private theorem nilpotent {A : Type} [CommRing A] [Algebra ℂ A] [Module.Finite ℂ A]
    {u v : A} (hm : LocalModel u v) : ∃ n : ℕ, u^n = 0 := by
  let V (n : ℕ) : Submodule ℂ A := LinearMap.range (LinearMap.mul ℂ A (u^n))
  let f (n : ℕ) := Module.finrank ℂ (V n)
  have ex : (Set.range f).Nonempty := ⟨_,0,rfl⟩
  obtain ⟨n,hn⟩ := Nat.sInf_mem ex
  have hle : V (n+1) ≤ V n := by
    rintro _ ⟨x,rfl⟩
    refine ⟨u*x,?_⟩
    change u^n*(u*x) = u^(n+1)*x
    rw [pow_succ,mul_assoc]
  have he : V (n+1) = V n := by
    apply Submodule.eq_of_le_of_finrank_le hle
    show f n ≤ f (n+1)
    rw [hn]
    exact Nat.sInf_le ⟨_,rfl⟩
  have he' : u^n ∈ V (n+1) := by
    rw [he]
    exact ⟨1,mul_one _⟩
  obtain ⟨x,hx⟩ := he'
  change u^(n+1)*x = u^n at hx
  have hu : IsUnit (1 - u*x) := by simpa [sub_eq_add_neg] using hm.unit (-x) 0
  refine ⟨n,hu.mul_right_inj.mp ?_⟩
  rw [mul_zero]
  linear_combination -hx

abbrev PairC := ℂ × ℂ

def Isolated (p q : Frame) (s t r u : ℝ) : Prop :=
  ∀ᶠ z in 𝓝 ((r,u) : PairC), dx p q s t z.1 z.2 = 0 →
    dx q p t s z.2 z.1 = 0 → z = ((r,u) : PairC)

private theorem vanishes {p q : Frame} {s t r u : ℝ} {f : representatives r u}
    (h : germ r u f ∈ ideal p q s t r u) :
    ∀ᶠ z in 𝓝 ((r,u) : PairC), dx p q s t z.1 z.2 = 0 →
      dx q p t s z.2 z.1 = 0 → f.val z = 0 := by
  let X₀ : representatives r u := ⟨Prod.fst,analyticAt_fst⟩
  let Y₀ : representatives r u := ⟨Prod.snd,analyticAt_snd⟩
  have hd (p q : Frame) (s t : ℝ) (x y : representatives r u) :
      dx p q s t (germ r u x) (germ r u y) = germ r u (dx p q s t x y) := by
    simp only [dx,map_add,map_sub,map_pow,map_mul,germ_real]
  obtain ⟨a,b,he⟩ := Ideal.mem_span_pair.mp h
  obtain ⟨a,rfl⟩ := germ_surjective r u a
  obtain ⟨b,rfl⟩ := germ_surjective r u b
  rw [X,Y,hd,hd,← map_mul,← map_mul,← map_add] at he
  have eq := (germ_eq_iff r u _ _).mp he
  filter_upwards [eq] with z hz hx hy
  change a.val z * dx p q s t z.1 z.2 + b.val z * dx q p t s z.2 z.1 = f.val z at hz
  rw [← hz,hx,hy,mul_zero,mul_zero,add_zero]

theorem isolated_of_finite {p q : Frame} {s t r u : ℝ}
    (h : Module.Finite ℂ (Local p q s t r u)) : Isolated p q s t r u := by
  let I := ideal p q s t r u
  have hm := descend (model r u) I
  obtain ⟨n,hn⟩ := nilpotent hm
  obtain ⟨m,hm'⟩ := nilpotent (exchange hm)
  let X₀ : representatives r u := ⟨Prod.fst,analyticAt_fst⟩
  let Y₀ : representatives r u := ⟨Prod.snd,analyticAt_snd⟩
  have hx : germ r u ((X₀ - algebraMap ℝ _ r)^n) ∈ I := by
    rw [map_pow,map_sub,germ_real,← Ideal.Quotient.eq_zero_iff_mem, map_pow]
    exact hn
  have hy : germ r u ((Y₀ - algebraMap ℝ _ u)^m) ∈ I := by
    rw [map_pow,map_sub,germ_real,← Ideal.Quotient.eq_zero_iff_mem, map_pow]
    exact hm'
  unfold Isolated
  filter_upwards [vanishes hx,vanishes hy] with z h₁ h₂ hf hg
  have h₃ : (z.1 - r)^n = 0 := h₁ hf hg
  have h₄ : (z.2 - u)^m = 0 := h₂ hf hg
  exact Prod.ext (sub_eq_zero.mp (eq_zero_of_pow_eq_zero h₃))
    (sub_eq_zero.mp (eq_zero_of_pow_eq_zero h₄))

/-- Goel's multiplicity sum, with finiteness of the real set and isolation
in the complex domain asserted explicitly. -/
def ConjectureObtuse :=
  ∀ (p q : Frame), Obtuse p q → ∀ s t : ℝ, 0 < s → 0 < t →
    ∃ inst : Fintype (Pairs p q s t), letI := inst;
      (∀ z : Pairs p q s t, Isolated p q s t z.val.1 z.val.2 ∧
        Module.Finite ℂ (Local p q s t z.val.1 z.val.2)) ∧ M p q s t ≤ 5

theorem from_total (h : TotalBound 5) : ConjectureObtuse := by
  intro p q ho s t hs ht
  obtain ⟨inst,hf,hM⟩ := h p q ho s t hs ht
  exact ⟨inst,fun z => ⟨isolated_of_finite (hf z),hf z⟩,hM⟩

#print axioms FivePairs.StationaryLength.isolated_of_finite
#print axioms FivePairs.StationaryLength.from_total
end FivePairs.StationaryLength
