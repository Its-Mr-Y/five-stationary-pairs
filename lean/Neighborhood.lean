module

public import Example120
public import Multiplicity

@[expose] public section

/-!
# A nonsymmetric neighborhood of the worked 120° example

Here a,b,c,d,e denote the top five coefficients of a degree-nine monic
polynomial. The open test below uses only strict linear inequalities in these
five coefficients. It certifies the same four Bernstein leaves as Example120.
-/

noncomputable section
namespace FivePairs.Neighborhood

open Polynomial Compact Filter Topology

def positive5 (a b c d e f : ℝ) : Prop :=
  0<a ∧ 0<b ∧ 0<c ∧ 0<d ∧ 0<e ∧ 0<f

def positive4 (a b c d e : ℝ) : Prop :=
  0<a ∧ 0<b ∧ 0<c ∧ 0<d ∧ 0<e

private theorem positive5_cert {a b c d e f : ℝ} (h : positive5 a b c d e f) (q : ℝ → ℝ) :
    Certified (bern5 a b c d e f) q := by
  obtain ⟨ha,hb,hc,hd,he,hf⟩ := h
  exact Certified.positive ha hb hc hd he hf

private theorem positive4_cert {a b c d e : ℝ} (h : positive4 a b c d e) (p : ℝ → ℝ) :
    Certified p (bern4 a b c d e) := by
  obtain ⟨ha,hb,hc,hd,he⟩ := h
  exact Certified.increasing ha hb hc hd he

/-- A fixed sufficient test on the top five coefficients. The blocks are
the positive chart's two halves, then the negative chart's derivative on
the left half and its value on the right half. -/
def passes (a b c d e : ℝ) : Prop :=
  positive5 e
    ((e+d)/2)
    ((e+2*d+(3/2*c))/4)
    ((e+3*d+3*(3/2*c)+(7/2*b))/8)
    ((e+4*d+6*(3/2*c)+4*(7/2*b)+(14*a))/16)
    ((e+5*d+10*(3/2*c)+10*(7/2*b)+5*(14*a)+126)/32) ∧
  positive5 ((e+5*d+10*(3/2*c)+10*(7/2*b)+5*(14*a)+126)/32)
    ((d+4*(3/2*c)+6*(7/2*b)+4*(14*a)+126)/16)
    (((3/2*c)+3*(7/2*b)+3*(14*a)+126)/8)
    (((7/2*b)+2*(14*a)+126)/4)
    (((14*a)+126)/2)
    126 ∧
  positive4 (5*d)
    (((5*d)+(-15/2*c))/2)
    (((5*d)+2*(-15/2*c)+(35/2*b))/4)
    (((5*d)+3*(-15/2*c)+3*(35/2*b)+(-70*a))/8)
    (((5*d)+4*(-15/2*c)+6*(35/2*b)+4*(-70*a)+630)/16) ∧
  positive5 (((-e)+5*d+10*(-3/2*c)+10*(7/2*b)+5*(-14*a)+126)/32)
    ((d+4*(-3/2*c)+6*(7/2*b)+4*(-14*a)+126)/16)
    (((-3/2*c)+3*(7/2*b)+3*(-14*a)+126)/8)
    (((7/2*b)+2*(-14*a)+126)/4)
    (((-14*a)+126)/2)
    126

theorem signs {a b c d e : ℝ} (h : passes a b c d e) :
    ∀ x : ℝ, (quintic a b c d e).IsRoot x → 0 < (quintic a b c d e).derivative.eval x := by
  obtain ⟨h1,h2,h3,h4⟩ := h
  apply upward_of_certificates a b c d e
  · apply Certified.split
    · rw [show (fun u : ℝ => valueChart a b c d e 1 (u/2)) =
        bern5 e
          ((e+d)/2)
          ((e+2*d+(3/2*c))/4)
          ((e+3*d+3*(3/2*c)+(7/2*b))/8)
          ((e+4*d+6*(3/2*c)+4*(7/2*b)+(14*a))/16)
          ((e+5*d+10*(3/2*c)+10*(7/2*b)+5*(14*a)+126)/32) by
            funext u; unfold valueChart bern5; ring]
      exact positive5_cert h1 _
    · rw [show (fun u : ℝ => valueChart a b c d e 1 ((1+u)/2)) =
        bern5 ((e+5*d+10*(3/2*c)+10*(7/2*b)+5*(14*a)+126)/32)
          ((d+4*(3/2*c)+6*(7/2*b)+4*(14*a)+126)/16)
          (((3/2*c)+3*(7/2*b)+3*(14*a)+126)/8)
          (((7/2*b)+2*(14*a)+126)/4)
          (((14*a)+126)/2)
          126 by
            funext u; unfold valueChart bern5; ring]
      exact positive5_cert h2 _
  · apply Certified.split
    · rw [show (fun u : ℝ => slopeChart a b c d (-1) (u/2)) =
        bern4 (5*d)
          (((5*d)+(-15/2*c))/2)
          (((5*d)+2*(-15/2*c)+(35/2*b))/4)
          (((5*d)+3*(-15/2*c)+3*(35/2*b)+(-70*a))/8)
          (((5*d)+4*(-15/2*c)+6*(35/2*b)+4*(-70*a)+630)/16) by
            funext u; unfold slopeChart bern4; ring]
      exact positive4_cert h3 _
    · rw [show (fun u : ℝ => valueChart a b c d e (-1) ((1+u)/2)) =
        bern5 (((-e)+5*d+10*(-3/2*c)+10*(7/2*b)+5*(-14*a)+126)/32)
          ((d+4*(-3/2*c)+6*(7/2*b)+4*(-14*a)+126)/16)
          (((-3/2*c)+3*(7/2*b)+3*(-14*a)+126)/8)
          (((7/2*b)+2*(-14*a)+126)/4)
          (((-14*a)+126)/2)
          126 by
            funext u; unfold valueChart bern5; ring]
      exact positive5_cert h4 _

theorem sufficient (p : ℝ[X])
    (h : passes (p.coeff 8) (p.coeff 7) (p.coeff 6) (p.coeff 5) (p.coeff 4)) :
    Slope.signTest p := signs h

theorem central_test : passes (-3) (175/64) (39/64) (5817/4096) (351/256) := by
  norm_num [passes,positive5,positive4]

variable {α : Type} [TopologicalSpace α] {z : α}

private theorem pos_near {f : α → ℝ} (h : ContinuousAt f z) (h₀ : 0 < f z) :
    ∀ᶠ x in 𝓝 z, 0 < f x := continuousAt_const.eventually_lt h h₀

set_option maxHeartbeats 1500000 in
theorem stable {a b c d e : α → ℝ} (ha : ContinuousAt a z) (hb : ContinuousAt b z)
    (hc : ContinuousAt c z) (hd : ContinuousAt d z) (he : ContinuousAt e z)
    (h : passes (a z) (b z) (c z) (d z) (e z)) :
    ∀ᶠ x in 𝓝 z, passes (a x) (b x) (c x) (d x) (e x) := by
  simp only [passes,positive5,positive4,Filter.eventually_and] at h ⊢
  rcases h with ⟨⟨h₁,h₂,h₃,h₄,h₅,h₆⟩,⟨h₇,h₈,h₉,h₁₀,h₁₁,h₁₂⟩,
    ⟨h₁₃,h₁₄,h₁₅,h₁₆,h₁₇⟩,⟨h₁₈,h₁₉,h₂₀,h₂₁,h₂₂,h₂₃⟩⟩
  repeat' first | apply And.intro | exact pos_near (by fun_prop) (by assumption)

#print axioms FivePairs.Neighborhood.sufficient
#print axioms FivePairs.Neighborhood.stable


/-! Continuity of every coefficient of the normalized resultant. -/

def family (z : α) (p : α → ℝ[X]) : Prop := ∀ k : ℕ, ContinuousAt (fun x => (p x).coeff k) z

namespace family

variable {p q : α → ℝ[X]}

theorem add (hp : family z p) (hq : family z q) : family z (fun x => p x + q x) := by
  intro k
  simp only [coeff_add]
  exact (hp k).add (hq k)

theorem sub (hp : family z p) (hq : family z q) : family z (fun x => p x - q x) := by
  intro k
  simp only [coeff_sub]
  exact (hp k).sub (hq k)

theorem mul (hp : family z p) (hq : family z q) : family z (fun x => p x * q x) := by
  intro k
  simp only [coeff_mul,ContinuousAt]
  exact tendsto_finsetSum _ fun i _ => (hp i.1).mul (hq i.2)

theorem constant (z : α) (p : ℝ[X]) : family z (fun _ => p) := fun _ => continuousAt_const

theorem ofReal {f : α → ℝ} (h : ContinuousAt f z) : family z (fun x => C (f x)) := by
  intro k
  simp only [coeff_C]
  split
  · exact h
  · exact continuousAt_const

theorem bezout {f g : α → Cubic.Coeff} (hf : ∀ i, family z (fun x => f x i))
    (hg : ∀ i, family z (fun x => g x i)) :
    family z (fun x => (Cubic.bez (f x) (g x)).det) := by
  have m (i j : Fin 4) : family z (fun x => Cubic.minor (f x) (g x) i j) :=
    ((hf i).mul (hg j)).sub ((hg i).mul (hf j))
  let A := m 0 1
  let B := m 0 2
  let D := m 0 3
  let E := (m 1 2).add D
  let F := m 1 3
  let G := m 2 3
  simp only [Matrix.det_fin_three]
  exact ((((((A.mul E).mul G).sub ((A.mul F).mul F)).sub ((B.mul B).mul G)).add
    ((B.mul F).mul D)).add ((D.mul B).mul F)).sub ((D.mul E).mul D)

end family

theorem Q_continuous {a n h b d w k : α → ℝ} (ha : ContinuousAt a z)
    (hn : ContinuousAt n z) (hh : ContinuousAt h z) (hb : ContinuousAt b z)
    (hd : ContinuousAt d z) (hw : ContinuousAt w z) (hk : ContinuousAt k z)
    (hne : -(1-(a z)^2)^2 ≠ 0) :
    family z (fun x => Slope.Q (a x) (n x) (h x) (b x) (d x) (w x) (k x)) := by
  unfold Slope.Q Slope.elim
  apply family.mul
  · apply family.ofReal
    exact (show ContinuousAt (fun x => -(1 - a x ^ 2)^2) z by fun_prop).inv₀ hne
  apply family.bezout
  all_goals
    intro i
    fin_cases i
    all_goals
      repeat' first | apply family.constant | apply family.add | apply family.sub | apply family.mul | apply family.ofReal
      all_goals fun_prop

#print axioms FivePairs.Neighborhood.Q_continuous


abbrev Parameters := ℝ × ℝ × ℝ × ℝ × ℝ × ℝ

def center : Parameters := (1/2,Real.sqrt 3/2,1/2,1,0,0)

def projected (p : Parameters) :=
  Slope.Q p.1 p.2.1 p.2.2.1 p.2.2.2.1 p.2.2.2.2.1 p.2.2.2.2.2 (1/2)

theorem center_passes : passes ((projected center).coeff 8) ((projected center).coeff 7)
    ((projected center).coeff 6) ((projected center).coeff 5) ((projected center).coeff 4) := by
  have hn : (Real.sqrt 3/2)^2 = 3/4 := by rw [div_pow,Real.sq_sqrt (by norm_num)]; norm_num
  unfold projected center
  simp only [Example120.projected hn,Example120.coefficients,projection,
    coeff_add,coeff_X_pow,coeff_C_mul,coeff_X,coeff_C]
  norm_num [passes,positive5,positive4]

/-- The certificate holds on an open neighborhood in six independent
parameters (a,n,h,b,d,W). No equality linking any of them is required. -/
theorem neighborhood_test : ∀ᶠ p in 𝓝 center, Slope.signTest (projected p) := by
  have cont : family center projected := by
    unfold projected
    apply Q_continuous <;> first | fun_prop | norm_num [center]
  have h := stable (cont 8) (cont 7) (cont 6) (cont 5) (cont 4) center_passes
  exact h.mono fun p hp => sufficient (projected p) hp

/-- The same neighborhood yields an upper bound for every finite collection
of distinct solutions of the two cubic stationarity equations. -/
theorem neighborhood_count :
    ∀ᶠ p in 𝓝 center,
      ∀ (ι : Type) [Fintype ι] (x y : ι → ℝ),
        Function.Injective (fun i => (x i,y i)) →
        (∀ i, Geometry.F p.1 p.2.1 p.2.2.1 p.2.2.2.1 p.2.2.2.2.1 p.2.2.2.2.2 (x i) (y i) = 0) →
        (∀ i, Geometry.G p.1 p.2.1 p.2.2.1 p.2.2.2.1 p.2.2.2.2.1 p.2.2.2.2.2 (x i) (y i) = 0) →
        Fintype.card ι ≤ 5 := by
  have ha : ContinuousAt (fun p : Parameters => p.1) center := by fun_prop
  have hn : ContinuousAt (fun p : Parameters => p.2.1) center := by fun_prop
  filter_upwards [neighborhood_test, pos_near ha (by norm_num [center]),
    ha.eventually_lt continuousAt_const (by norm_num [center] : center.1 < 1),
    pos_near hn (by norm_num [center])] with p hp ha₁ ha₂ hn₁
  intro ι _ x y hinj hf hg
  exact (Slope.count ha₁ hn₁ _ _ _ _ (1/2) x y hinj hf hg
    (Slope.nonzero ha₁ ha₂ _ _ _ _ _ _)).trans (Slope.five_roots ha₁ ha₂ _ _ _ _ _ _ hp)

#print axioms FivePairs.Neighborhood.neighborhood_test
#print axioms FivePairs.Neighborhood.neighborhood_count


def orbit (p : Parameters) : LocalLength.Orbit :=
  ⟨p.1,p.2.1,p.2.2.1,p.2.2.2.1,p.2.2.2.2.1,p.2.2.2.2.2⟩

/-- Total multiplicity is bounded on a full-dimensional open region.
The local lengths are evaluated at the original, unprojected parameters. -/
theorem neighborhood_length :
    ∃ ε : ℝ, 0 < ε ∧ ∀ p : Parameters, dist p center < ε →
      ∀ (ι : Type) [Fintype ι] (x y : ι → ℝ),
        Function.Injective (fun i => (x i,y i)) →
        ∑ i, LocalLength.lengthAt (orbit p) (x i) (y i) ≤ 5 := by
  apply Metric.eventually_nhds_iff.mp
  have ha : ContinuousAt (fun p : Parameters => p.1) center := by fun_prop
  have hn : ContinuousAt (fun p : Parameters => p.2.1) center := by fun_prop
  filter_upwards [neighborhood_test, pos_near ha (by norm_num [center]),
    ha.eventually_lt continuousAt_const (by norm_num [center] : center.1 < 1),
    pos_near hn (by norm_num [center])] with p hp ha₁ ha₂ hn₁
  intro ι _ x y hinj
  exact LocalLength.five (orbit p) ha₁ ha₂ hn₁ (1/2) hp x y hinj

#print axioms FivePairs.Neighborhood.neighborhood_length

end FivePairs.Neighborhood
