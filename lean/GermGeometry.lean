module

public import GermModel

/-!
The multiplicity statement uses the two unnormalised derivatives, in the
original coordinates and with either ordering of the parabolas. Work in
any two-variable local model, then pass to its gradient quotient.
-/
@[expose] public section
noncomputable section
namespace FivePairs.StationaryLength
open Geometry Domain
open LocalLength (Orbit lengthAt)

variable {A : Type} [CommRing A] [Algebra ℂ A] [Algebra ℝ A] [IsScalarTower ℝ ℂ A]

/-- First partial of one quarter of the squared distance. The second is
obtained by swapping the frames, scales and variables. -/
def dx {B : Type} [CommRing B] [Algebra ℝ B] (p q : Frame) (s t : ℝ) (x y : B) :=
  let c := algebraMap ℝ B
  x^3 - c (dot p.u q.u)*x*y^2 + c (2*t*dot p.u q.m)*x*y + c (s*dot p.m q.u)*y^2 +
    c (s^2+dot p.u q.u*t^2)*x - c (2*s*t*dot p.m q.m)*y - c (s*t^2*dot p.m q.u)

theorem first_partial (p q : Frame) (s t x y : ℝ) :
    HasDerivAt (fun z => energy p q s t z y) (dx p q s t x y) x := by
  let a := s^2 + dot p.u q.u*(t^2-y^2) + 2*t*dot p.u q.m*y
  let b := s*dot p.m q.u*(y^2-t^2) - 2*s*t*dot p.m q.m*y
  have hx := hasDerivAt_id' x
  have hd := ((((hx.pow 4).div_const 4).add (((hx.pow 2).const_mul a).div_const 2)).add
      (hx.const_mul b)).add_const (energy p q s t 0 y)
  convert hd using 1
  · funext z
    simp only [Pi.add_apply,Pi.pow_apply,a,b,energy_expansion]
    ring
  · simp [a,b,dx]
    ring

theorem stationary_dx (p q : Frame) (s t x y : ℝ) :
    stationary p q s t x y ↔ dx p q s t x y = 0 ∧ dx q p t s y x = 0 := by
  have hf := first_partial p q s t x y
  have hg := first_partial q p t s y x
  have he : (fun z => energy q p t s z x) = fun z => energy p q s t x z := by
    funext z; rw [energy,energy,norm_sub_rev]
  rw [he] at hg
  exact ⟨fun h => ⟨hf.unique h.1,hg.unique h.2⟩,
    fun h => ⟨h.1 ▸ hf,h.2 ▸ hg⟩⟩

omit [Algebra ℝ A] [IsScalarTower ℝ ℂ A] in
theorem exchange {u v : A} (hm : LocalModel u v) : LocalModel v u := by
  constructor
  · intro z
    obtain ⟨c,p,q,h⟩ := hm.split z
    exact ⟨c,q,p,by rw [h,add_right_comm]⟩
  · intro p q
    rw [add_right_comm]
    exact hm.unit q p

omit [IsScalarTower ℝ ℂ A] in
theorem transport {u v : A} (hm : LocalModel u v) {a b : ℝ}
    (ha : a ≠ 0) (hb : b ≠ 0) :
    LocalModel (algebraMap ℝ A a * u) (algebraMap ℝ A b * v) := by
  let c := algebraMap ℝ A
  constructor
  · intro z
    obtain ⟨d,p,q,h⟩ := hm.split z
    refine ⟨d,c a⁻¹ * p,c b⁻¹ * q,?_⟩
    have ea : c a * c a⁻¹ = 1 := by rw [← map_mul,mul_inv_cancel₀ ha,map_one]
    have eb : c b * c b⁻¹ = 1 := by rw [← map_mul,mul_inv_cancel₀ hb,map_one]
    rw [h, mul_mul_mul_comm (c a) u, mul_mul_mul_comm (c b) v, ea,eb,one_mul,one_mul]
  · intro p q
    rw [mul_comm _ u,mul_comm _ v,mul_assoc u,mul_assoc v]
    exact hm.unit _ _

def orbit (p q : Frame) (h e f : ℝ) : Orbit :=
  ⟨angle p q,normal p q,h,e*bCoeff p q,f*dCoeff p q,e*f*wCoeff p q⟩

set_option maxHeartbeats 2500000 in
theorem transform {B : Type} [CommRing B] [Algebra ℝ B]
    {p q : Frame} (ho : Obtuse p q) {e f : ℝ}
    (he : e=1 ∨ e= -1) (hf : f=1 ∨ f= -1)
    (s h : ℝ) (X Y : B) :
    let c := algebraMap ℝ B
    let o := orbit p q h e f
    c s ^ 3 * LocalLength.F o (c e * X) (c f * Y) =
      c e * dx p q s (s*h) (c s * X) (c s * Y) ∧
    c s ^ 3 * LocalLength.G o (c e * X) (c f * Y) =
      c f * dx q p (s*h) s (c s * Y) (c s * X) := by
  obtain ⟨ha,hb,hd,hw⟩ := coeffs ho
  simp only [LocalLength.F,LocalLength.G,orbit,dx,Geometry.symm q.u p.u,
    Geometry.symm q.u p.m,Geometry.symm q.m p.u,Geometry.symm q.m p.m,ha,hb,hd,hw]
  rcases he with rfl|rfl <;> rcases hf with rfl|rfl <;>
    simp only [map_add,map_mul,map_sub,map_pow,map_neg,map_one,map_ofNat] <;>
    constructor <;> ring


theorem vanish {B : Type} [CommRing B] [Algebra ℝ B]
    {p q : Frame} (ho : Obtuse p q) {e f : ℝ}
    (he : e=1 ∨ e= -1) (hf : f=1 ∨ f= -1)
    {s t : ℝ} (hs : 0 < s) (x y : B)
    (hx : dx p q s t x y = 0) (hy : dx q p t s y x = 0) :
    let c := algebraMap ℝ B
    let o := orbit p q (t/s) e f
    LocalLength.F o (c (e/s)*x) (c (f/s)*y) = 0 ∧
    LocalLength.G o (c (e/s)*x) (c (f/s)*y) = 0 := by
  let c := algebraMap ℝ B
  have sc (z : B) : c s * (c (s⁻¹) * z) = z := by
    rw [← mul_assoc,← map_mul,mul_inv_cancel₀ hs.ne',map_one,one_mul]
  have h := transform ho he hf s (t/s) (c (s⁻¹)*x) (c (s⁻¹)*y)
  have hh (a : ℝ) (z : B) : c a * (c (s⁻¹) * z) = c (a/s)*z := by
    rw [← mul_assoc,← map_mul,div_eq_mul_inv]
  dsimp only at h
  rw [sc,sc,mul_div_cancel₀ t hs.ne',hx,hy,mul_zero,mul_zero,hh,hh] at h
  have hu : IsUnit (c s ^ 3) := ((isUnit_iff_ne_zero.mpr hs.ne').map c).pow _
  exact ⟨hu.mul_right_inj.mp (h.1.trans (mul_zero _).symm),
    hu.mul_right_inj.mp (h.2.trans (mul_zero _).symm)⟩

omit [Algebra ℝ A] [IsScalarTower ℝ ℂ A] in
theorem descend {u v : A} (hm : LocalModel u v) (I : Ideal A) :
    LocalModel (Ideal.Quotient.mk I u) (Ideal.Quotient.mk I v) := by
  let f := Ideal.Quotient.mkₐ ℂ I
  constructor
  · intro z
    obtain ⟨z,rfl⟩ := Ideal.Quotient.mk_surjective z
    obtain ⟨c,p,q,h⟩ := hm.split z
    refine ⟨c, f p, f q, ?_⟩
    have he := congrArg f h
    simp only [map_add,map_mul,AlgHom.commutes] at he
    exact he
  · intro x y
    obtain ⟨x,rfl⟩ := Ideal.Quotient.mk_surjective x
    obtain ⟨y,rfl⟩ := Ideal.Quotient.mk_surjective y
    have he := (hm.unit x y).map f
    simp only [map_add,map_mul,map_one] at he
    exact he

def gradientIdeal (p q : Frame) (s t : ℝ) (x y : A) :=
  Ideal.span ({dx p q s t x y,dx q p t s y x} : Set A)

abbrev GradientQuotient (p q : Frame) (s t : ℝ) (x y : A) :=
  A ⧸ gradientIdeal p q s t x y

omit [Algebra ℂ A] [IsScalarTower ℝ ℂ A] in
theorem grad_zero (p q : Frame) (s t : ℝ) (x y : A) :
    let f := Ideal.Quotient.mk (gradientIdeal p q s t x y)
    dx p q s t (f x) (f y) = 0 ∧ dx q p t s (f y) (f x) = 0 := by
  let I := gradientIdeal p q s t x y
  let φ := Ideal.Quotient.mkₐ ℝ I
  have hx : φ (dx p q s t x y) = 0 := Ideal.Quotient.eq_zero_iff_mem.mpr
    (Ideal.subset_span (by simp))
  have hy : φ (dx q p t s y x) = 0 := Ideal.Quotient.eq_zero_iff_mem.mpr
    (Ideal.subset_span (by simp))
  simp only [dx,map_add,map_sub,map_mul,map_pow,AlgHom.commutes] at hx hy ⊢
  exact ⟨hx,hy⟩


/-- The algebraic comparison between a local algebra and the polynomial
cut. The application supplies the proof to this interface. -/
def Comparison := ∀ {B : Type} [CommRing B] [Algebra ℂ B] [Algebra ℝ B]
    [IsScalarTower ℝ ℂ B] {o : Orbit}, Physical o → ∀ {r u : ℝ} {x y : B},
    LocalModel (x - algebraMap ℝ B r) (y - algebraMap ℝ B u) →
    LocalLength.F o x y = 0 → LocalLength.G o x y = 0 →
    Module.Finite ℂ B ∧ Module.finrank ℂ B ≤ lengthAt o r u

/-- A different local algebra may be used at every stationary pair. -/
def Lengths (d : ℕ) :=
  ∀ (p q : Frame), Obtuse p q → ∀ s t : ℝ, 0 < s → 0 < t →
    ∀ (ι : Type) [Fintype ι] (r u : ι → ℝ), Function.Injective (fun i => (r i,u i)) →
    (∀ i, stationary p q s t (r i) (u i)) →
    ∀ (B : ι → Type) [∀ i, CommRing (B i)] [∀ i, Algebra ℂ (B i)]
      [∀ i, Algebra ℝ (B i)] [∀ i, IsScalarTower ℝ ℂ (B i)]
      (x y : ∀ i, B i),
      (∀ i, LocalModel (x i - algebraMap ℝ (B i) (r i)) (y i - algebraMap ℝ (B i) (u i))) →
      (∀ i, dx p q s t (x i) (y i) = 0) → (∀ i, dx q p t s (y i) (x i) = 0) →
      (∀ i, Module.Finite ℂ (B i)) ∧ ∑ i, Module.finrank ℂ (B i) ≤ d

omit [IsScalarTower ℝ ℂ A] in
theorem model_scaled {x y : A} {r u : ℝ}
    (hm : LocalModel (x - algebraMap ℝ A r) (y - algebraMap ℝ A u))
    {a b : ℝ} (ha : a ≠ 0) (hb : b ≠ 0) :
    LocalModel (algebraMap ℝ A a*x - algebraMap ℝ A (a*r))
      (algebraMap ℝ A b*y - algebraMap ℝ A (b*u)) := by
  rw [map_mul,map_mul,← mul_sub,← mul_sub]
  exact transport hm ha hb

set_option maxHeartbeats 2000000 in
private theorem ordered {d : ℕ} (bound : AllLengths d) (cmp : Comparison)
    {p q : Frame} (ho : Obtuse p q) {s t : ℝ} (hs : 0 < s) (ht : 0 < t)
    (hle : t ≤ s) {ι : Type} [Fintype ι] (r u : ι → ℝ)
    (hi : Function.Injective (fun i => (r i,u i)))
    (h : ∀ i, stationary p q s t (r i) (u i))
    (B : ι → Type) [∀ i, CommRing (B i)] [∀ i, Algebra ℂ (B i)]
    [∀ i, Algebra ℝ (B i)] [∀ i, IsScalarTower ℝ ℂ (B i)]
    (x y : ∀ i, B i)
    (hm : ∀ i, LocalModel (x i - algebraMap ℝ (B i) (r i)) (y i - algebraMap ℝ (B i) (u i)))
    (hx : ∀ i, dx p q s t (x i) (y i) = 0) (hy : ∀ i, dx q p t s (y i) (x i) = 0) :
    (∀ i, Module.Finite ℂ (B i)) ∧ ∑ i, Module.finrank ℂ (B i) ≤ d := by
  obtain ⟨ha,ha',hn,hn'⟩ := angle_bounds ho
  obtain ⟨hu,hb,hd,hw⟩ := coeffs ho
  obtain ⟨hb₁,hd₁,hrel⟩ := orientation hu hb hd hw hn hn'
  obtain ⟨e,f,he,hf,hchart⟩ := chart_exists hb₁ hd₁ hrel
  let o := orbit p q (t/s) e f
  have phys : Physical o := ⟨ha,ha',hn,hn',div_pos ht hs,(div_le_one hs).mpr hle⟩
  have se : e/s ≠ 0 := div_ne_zero (by rcases he with rfl|rfl <;> norm_num) hs.ne'
  have sf : f/s ≠ 0 := div_ne_zero (by rcases hf with rfl|rfl <;> norm_num) hs.ne'
  let a (i : ι) := (e/s)*r i
  let b (i : ι) := (f/s)*u i
  have g (i : ι) : LocalLength.F o (a i) (b i) = 0 ∧ LocalLength.G o (a i) (b i) = 0 := by
    obtain ⟨h₁,h₂⟩ := (stationary_dx p q s t (r i) (u i)).mp (h i)
    exact vanish ho he hf hs _ _ h₁ h₂
  have inject : Function.Injective fun i => (a i,b i) := by
    intro i j eq
    apply hi
    exact Prod.ext (mul_left_cancel₀ se (Prod.mk.inj eq).1)
      (mul_left_cancel₀ sf (Prod.mk.inj eq).2)
  have each (i : ι) : Module.Finite ℂ (B i) ∧ Module.finrank ℂ (B i) ≤ lengthAt o (a i) (b i) := by
    have z := vanish ho he hf hs _ _ (hx i) (hy i)
    exact cmp phys (model_scaled (hm i) se sf) z.1 z.2
  exact ⟨fun i => (each i).1, (Finset.sum_le_sum (s := Finset.univ)
    (fun i _ => (each i).2)).trans (bound o phys hchart ι a b inject
      (fun i => (g i).1) (fun i => (g i).2))⟩

theorem transfer {d : ℕ} (bound : AllLengths d) (cmp : Comparison) : Lengths d := by
  intro p q ho s t hs ht ι _ r u hi h B _ _ _ _ x y hm hx hy
  rcases le_total t s with hle|hle
  · exact ordered bound cmp ho hs ht hle r u hi h B x y hm hx hy
  · have ho' : Obtuse q p := by rwa [Obtuse,Geometry.symm]
    exact ordered bound cmp ho' ht hs hle u r
      (fun _ _ eq => hi (Prod.ext (Prod.mk.inj eq).2 (Prod.mk.inj eq).1))
      (fun i => (swap p q s t (r i) (u i)).mp (h i))
      B y x (fun i => exchange (hm i)) hy hx

#print axioms FivePairs.StationaryLength.transfer

end FivePairs.StationaryLength
