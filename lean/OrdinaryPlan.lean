module

public import Ordinary

@[expose] public section
namespace FivePairs.Ordinary
open Cover Domain Geometry

theorem S_mono {u v : ℝ} (hu : 0 ≤ u) (huv : u ≤ v) (hv : v ≤ 1) : S u ≤ S v := by
  apply (div_le_div_iff₀ (by positivity : 0 < 1+u^2) (by positivity : 0 < 1+v^2)).mpr
  have h : 0 ≤ 1-u*v := by nlinarith
  linarith only [mul_nonneg (sub_nonneg.mpr huv) h]

theorem angles {u v a : ℝ} (ha : 0 < a) (ha' : a < 1)
    (hu : u ∈ Set.Icc (5/8:ℝ) (3/4)) (hv : v ∈ Set.Icc (1/4:ℝ) (1/2)) :
    let d := C u*C v + (-1)*Real.sqrt (1-C u^2)*S v
    C u ∈ Set.Icc (0.28:ℝ) 0.44 ∧ d ∈ Set.Icc (-0.6:ℝ) 0 ∧
    C v - (1-a)*C u*d ∈ Set.Icc (0.6:ℝ) 1.2 := by
  have u₀ : 0 ≤ u := by linarith [hu.1]
  have v₀ : 0 ≤ v := by linarith [hv.1]
  have e : Real.sqrt (1-C u^2) = S u := by
    rw [← circle, Real.sqrt_sq (by unfold S; positivity : 0 ≤ S u)]
  have b₁ := C_antitone u₀ hu.2
  have b₂ := C_antitone (by norm_num) hu.1
  have c₁ := C_antitone v₀ hv.2
  have c₂ := C_antitone (by norm_num) hv.1
  have r₁ := S_mono (by norm_num) hu.1 (by linarith [hu.2])
  have r₂ := S_mono u₀ hu.2 (by norm_num)
  have s₁ := S_mono (by norm_num) hv.1 (by linarith [hv.2])
  have s₂ := S_mono v₀ hv.2 (by norm_num)
  norm_num [C,S] at b₁ b₂ c₁ c₂ r₁ r₂ s₁ s₂
  dsimp only
  rw [e]
  have B : C u ∈ Set.Icc (0.28:ℝ) 0.44 := by unfold C; constructor <;> linarith
  have D : C u*C v + -1*S u*S v ∈ Set.Icc (-0.6:ℝ) 0 := by
    unfold C S
    constructor
    · nlinarith only [b₁,c₁,r₂,s₂,r₁,s₁]
    · nlinarith only [b₂,c₂,b₁,c₁,r₁,s₁]
  refine ⟨B,D,?_⟩
  have h : (1-a)*C u ∈ Set.Icc (0:ℝ) 0.44 := by
    constructor <;> nlinarith [B.1,B.2]
  have C₁ : 0.6 ≤ C v := by unfold C; linarith only [c₁]
  have C₂ : C v ≤ 0.89 := by unfold C; linarith only [c₂]
  change C v - (1-a)*C u*(C u*C v + -1*S u*S v) ∈ Set.Icc (0.6:ℝ) 1.2
  constructor <;> nlinarith only [h.1,h.2,C₁,C₂,D.1,D.2]

/-- All quantities are in units of 2⁻⁵⁰. -/
def accepts (k : ℕ) (b : Box) : Bool :=
  decide (k = 0 ∧ scale ≤ 2*(b 1).lo ∧
    5*scale ≤ 8*(b 2).lo ∧ 4*(b 2).hi ≤ 3*scale ∧
    scale ≤ 4*(b 3).lo ∧ 2*(b 3).hi ≤ scale ∧
    ((8*(b 0).hi ≤ scale ∧ 8*(b 1).hi ≤ 5*scale) ∨
    (16*(b 0).hi ≤ scale ∧ 4*(b 1).hi ≤ 3*scale)))

theorem verified {k : ℕ} {b : Box} (ok : accepts k b = true) : Test (regular (-1)) false k b := by
  intro p hp phys
  obtain ⟨rfl,hh,hu,hu',hv,hv',hr⟩ := of_decide_eq_true ok
  have u : p 2 ∈ Set.Icc (5/8:ℝ) (3/4) := by
    have l : (5:ℝ)*scale ≤ 8*(b 2).lo := by exact_mod_cast hu
    have r : (4:ℝ)*(b 2).hi ≤ 3*scale := by exact_mod_cast hu'
    have := hp 2
    norm_num [scale] at l r this
    constructor <;> linarith [this.1,this.2]
  have v : p 3 ∈ Set.Icc (1/4:ℝ) (1/2) := by
    have l : (scale:ℝ) ≤ 4*(b 3).lo := by exact_mod_cast hv
    have r : (2:ℝ)*(b 3).hi ≤ scale := by exact_mod_cast hv'
    have := hp 3
    norm_num [scale] at l r this
    constructor <;> linarith [this.1,this.2]
  have h : 1/2 ≤ p 1 := by
    have l : (scale:ℝ) ≤ 2*(b 1).lo := by exact_mod_cast hh
    have := (hp 1).1
    norm_num [scale] at l this
    linarith
  have r : (p 0 ≤ 1/8 ∧ p 1 ≤ 5/8) ∨ (p 0 ≤ 1/16 ∧ p 1 ≤ 3/4) := by
    have l := (hp 0).2
    have r := (hp 1).2
    norm_num [scale] at l r
    rcases hr with ⟨ha,ha'⟩|⟨ha,ha'⟩
    · have t : (8:ℝ)*(b 0).hi ≤ scale := by exact_mod_cast ha
      have t' : (8:ℝ)*(b 1).hi ≤ 5*scale := by exact_mod_cast ha'
      norm_num [scale] at t t'
      left; constructor <;> linarith
    · have t : (16:ℝ)*(b 0).hi ≤ scale := by exact_mod_cast ha
      have t' : (4:ℝ)*(b 1).hi ≤ 3*scale := by exact_mod_cast ha'
      norm_num [scale] at t t'
      right; constructor <;> linarith
  have ha : 0 < p 0 := phys.1
  have ha' : p 0 < 1 := phys.2.1
  obtain ⟨B,D,W⟩ := angles ha ha' u v
  exact region ha ha' phys.2.2.2.1 B D W h r

def Remaining : Prop :=
  ordinary0.AtLeaves (Test (regular 1) false) unitBox ∧
    ordinary1.AtLeaves (fun k b => accepts k b = false → Test (regular (-1)) false k b) unitBox

theorem restore (h : Remaining) : NormalChecks := by
  refine ⟨h.1,?_⟩
  suffices ∀ (t : Plan) (b : Box),
      t.AtLeaves (fun k c => accepts k c = false → Test (regular (-1)) false k c) b →
      t.AtLeaves (Test (regular (-1)) false) b from this _ _ h.2
  intro t
  induction t with
  | ordinary k =>
    intro b test
    cases e : accepts k b
    · exact test e
    · exact verified e
  | corner | collar => intros; trivial
  | split i l r a d =>
    intro b h
    rw [Plan.AtLeaves] at h ⊢
    exact ⟨a _ h.1,d _ h.2⟩

def pending (b : Box) : Plan → ℕ
  | .ordinary k => if accepts k b then 0 else 1
  | .corner | .collar => 0
  | .split i l r => pending (left b i) l + pending (right b i) r

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
theorem outstanding : ordinary0.count + pending unitBox ordinary1 = 10037 := by decide +kernel

#print axioms FivePairs.Ordinary.verified
#print axioms FivePairs.Ordinary.restore
#print axioms FivePairs.Ordinary.outstanding
end FivePairs.Ordinary
