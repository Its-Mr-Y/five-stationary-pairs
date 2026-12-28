module

public import PlanData
public import Multiplicity
public import Compact

/-! Join the checked dyadic partitions to the nine-degree projection.
This file keeps the unproved leaf signs and the near-opposition estimate
as explicit hypotheses. -/

@[expose] public section
noncomputable section
namespace FivePairs.Domain
open Cover LocalLength

/-- Index ordering in orbit-checks/generate.py and orbit-checks/cusp.py. -/
def slope (corner : Bool) (k : ℕ) : ℝ :=
  match k with
  | 0 => 0 | 1 => 1 | 2 => -1
  | 3 => if corner then 1/2 else 2
  | 4 => if corner then -1/2 else -2
  | 5 => if corner then 2 else 1/2
  | 6 => if corner then -2 else -1/2
  | 7 => 3 | 8 => -3 | 9 => 7 | _ => -7

def chart (a h b v σ : ℝ) : Orbit :=
  let d := b*Geometry.C v + σ*Real.sqrt (1-b^2)*Geometry.S v
  ⟨a,Real.sqrt (1-a^2),h,b,d,Geometry.C v - (1-a)*b*d⟩

def regular (σ : ℝ) (p : Point) : Orbit :=
  chart (p 0) (p 1) (Geometry.C (p 2)) (p 3) σ

/-- All five parameters lie in [0,1], with the fixed face coordinate ignored.
The last coordinate is the second orientation half-angle. -/
def face (σ : ℝ) (j : ℕ) (p : Point) : Orbit :=
  let R := p 0 / (if j < 2 then 32 else 16)
  let A := if j = 0 then 1 else p 1
  let H := if j = 1 then 1 else p 2
  let E := if j = 2 then 1 else if j = 3 then -1 else 2*p 3 - 1
  chart (R*A) (R*H) (Geometry.B₀+R*E) (p 4) σ

def Physical (o : Orbit) : Prop :=
  0 < o.a ∧ o.a < 1 ∧ 0 < o.n ∧ o.n^2 = 1-o.a^2 ∧ 0 < o.h ∧ o.h ≤ 1

def Bound (o : Orbit) (d : ℕ) : Prop :=
  ∀ (ι : Type) [Fintype ι] (r s : ι → ℝ), Function.Injective (fun i => (r i,s i)) →
    (∀ i, F o (r i) (s i) = 0) → (∀ i, G o (r i) (s i) = 0) →
    ∑ i, lengthAt o (r i) (s i) ≤ d

def Test (m : Point → Orbit) (c : Bool) (k : ℕ) (b : Box) : Prop :=
  ∀ p, Inside b p → Physical (m p) →
    let o := m p
    Slope.signTest (Slope.Q o.a o.n o.h o.b o.d o.W (slope c k))

def NormalChecks : Prop :=
  ordinary0.AtLeaves (Test (regular 1) false) unitBox ∧
  ordinary1.AtLeaves (Test (regular (-1)) false) unitBox

def CornerChecks : Prop :=
  corner0.AtLeaves (Test (face (-1) 0) true) unitBox ∧
  corner1.AtLeaves (Test (face (-1) 1) true) unitBox ∧
  corner2.AtLeaves (Test (face (-1) 2) true) unitBox ∧
  corner3.AtLeaves (Test (face (-1) 3) true) unitBox ∧
  corner4.AtLeaves (Test (face 1 0) true) unitBox ∧
  corner5.AtLeaves (Test (face 1 1) true) unitBox ∧
  corner6.AtLeaves (Test (face 1 2) true) unitBox ∧
  corner7.AtLeaves (Test (face 1 3) true) unitBox

def AxisCheck : Prop :=
  ∀ σ : ℝ, (σ=1 ∨ σ= -1) → ∀ p, Inside unitBox p → Physical (regular σ p) →
    99999/100000 ≤ p 0 → Bound (regular σ p) 3

theorem test_bound {m : Point → Orbit} {p : Point} {c : Bool} {k : ℕ} {b : Box}
    (ht : Test m c k b) (hc : Inside b p) (h : Physical (m p)) : Bound (m p) 5 := by
  intro ι _ r s inj _ _
  exact five (m p) h.1 h.2.1 h.2.2.1 (slope c k) (ht p hc h) r s inj

theorem unit {p : Point} (hp : ∀ i, p i ∈ Set.Icc (0:ℝ) 1) : Inside unitBox p := by
  intro i
  have hi := hp i
  simp only [unitBox,scale, Nat.cast_zero, Nat.cast_mul, Nat.cast_ofNat]
  constructor <;> linarith [hi.1,hi.2]

theorem plane_bound (hc : CornerChecks) {σ : ℝ} (hs : σ=1 ∨ σ= -1)
    {j : ℕ} (hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3)
    (p : Point) (hp : Inside unitBox p) (phys : Physical (face σ j p)) :
    Bound (face σ j p) 5 := by
  obtain ⟨t,hv,ht⟩ : ∃ t : Plan, t.check true unitBox = true ∧
      t.AtLeaves (Test (face σ j) true) unitBox := by
    obtain ⟨h₀,h₁,h₂,h₃,h₄,h₅,h₆,h₇⟩ := hc
    rcases hs with rfl | rfl <;> rcases hj with rfl | rfl | rfl | rfl
    · exact ⟨_,check_corner4,h₄⟩
    · exact ⟨_,check_corner5,h₅⟩
    · exact ⟨_,check_corner6,h₆⟩
    · exact ⟨_,check_corner7,h₇⟩
    · exact ⟨_,check_corner0,h₀⟩
    · exact ⟨_,check_corner1,h₁⟩
    · exact ⟨_,check_corner2,h₂⟩
    · exact ⟨_,check_corner3,h₃⟩
  rcases t.cover hv ht hp with ⟨k,cell,h,hp'⟩ | ⟨h,_⟩
  · exact test_bound h hp' phys
  · contradiction

theorem from_corner (hc : CornerChecks) {σ : ℝ} (hs : σ=1 ∨ σ= -1)
    (p : Point) (hp : ∀ i, p i ∈ Set.Icc (0:ℝ) 1)
    (phys : Physical (regular σ p)) (h : InCorner p) :
    Bound (regular σ p) 5 := by
  obtain ⟨R,A,H,E,hR,hA,hH,hE,ha,hh,hb,face'⟩ :=
    Geometry.corner_faces (a := p 0) (h := p 1) (u := p 2) ⟨phys.1,h.1⟩
      ⟨phys.2.2.2.2.1,h.2.1⟩ h.2.2
  let b : ℝ → Point := fun t j =>
    match j with
    | 0 => R*t | 1 => A | 2 => H | 3 => (E+1)/2 | _ => p 3
  have inside (t : ℝ) (ht : 0 < t) (hu : R ≤ 1/t) : Inside unitBox (b t) := by
    apply unit
    rintro (_|_|_|_|j)
    · exact ⟨(mul_pos hR ht).le,(le_div_iff₀ ht).mp hu⟩
    · exact hA
    · exact hH
    · change (E+1)/2 ∈ Set.Icc (0:ℝ) 1
      exact ⟨by linarith [hE.1],by linarith [hE.2]⟩
    · exact hp 3
  obtain ⟨j,hj,q,hq,he⟩ : ∃ j, (j=0 ∨ j=1 ∨ j=2 ∨ j=3) ∧
      ∃ q, Inside unitBox q ∧ regular σ p = face σ j q := by
    rcases face' with ⟨hA' | hH',hR'⟩ | ⟨hE' | hE',hR'⟩
    · refine ⟨0, by simp, b 32, inside 32 (by norm_num) hR', ?_⟩
      unfold regular
      rw [ha,hh,hb,hA']
      simp [face,b]
      ring_nf
    · refine ⟨1, by simp, b 32, inside 32 (by norm_num) hR', ?_⟩
      unfold regular
      rw [ha,hh,hb,hH']
      simp [face,b]
      ring_nf
    · refine ⟨2, by simp, b 16, inside 16 (by norm_num) hR', ?_⟩
      unfold regular
      rw [ha,hh,hb,hE']
      simp [face,b]

    · refine ⟨3, by simp, b 16, inside 16 (by norm_num) hR', ?_⟩
      unfold regular
      rw [ha,hh,hb,hE']
      simp [face,b]

  rw [he] at phys ⊢
  exact plane_bound hc hs hj q hq phys

theorem reduce (ho : NormalChecks) (hc : CornerChecks) (hz : AxisCheck)
    {σ : ℝ} (hs : σ=1 ∨ σ= -1) (p : Point) (hp : ∀ i, p i ∈ Set.Icc (0:ℝ) 1)
    (phys : Physical (regular σ p)) : Bound (regular σ p) 5 := by
  obtain ⟨tree,hv,ht⟩ : ∃ tree : Plan, tree.check false unitBox = true ∧
      tree.AtLeaves (Test (regular σ) false) unitBox := by
    rcases hs with rfl | rfl
    · exact ⟨_,check_ordinary0,ho.1⟩
    · exact ⟨_,check_ordinary1,ho.2⟩
  rcases tree.cover hv ht (unit hp) with ⟨_,_,ht',h⟩ | ⟨_,h | h⟩
  · exact test_bound ht' h phys
  · exact from_corner hc hs p hp phys h
  · intro ι _ r s hi hf hg
    exact (hz σ hs p (unit hp) phys h ι r s hi hf hg).trans (by decide)

/-- The partial theorem isolates three remaining, explicitly named obligations. -/
theorem for_chart (ho : NormalChecks) (hc : CornerChecks) (hz : AxisCheck)
    {a n h b d W u v σ : ℝ}
    (phys : Physical ⟨a,n,h,b,d,W⟩) (hu : u ∈ Set.Icc (0:ℝ) 1) (hv : v ∈ Set.Icc (0:ℝ) 1)
    (hs : σ=1 ∨ σ= -1) (hb : b = Geometry.C u)
    (hd : d = Geometry.C u*Geometry.C v + σ*Geometry.S u*Geometry.S v)
    (hW : W = Geometry.C v - (1-a)*b*d) : Bound ⟨a,n,h,b,d,W⟩ 5 := by
  rcases phys with ⟨ha,ha',hn,hn',hh,hh'⟩
  let p : Point := fun j => match j with | 0 => a | 1 => h | 2 => u | _ => v
  have hp : ∀ i, p i ∈ Set.Icc (0:ℝ) 1 := by
    rintro (_|_|_|j)
    · exact ⟨ha.le,ha'.le⟩
    · exact ⟨hh.le,hh'⟩
    · exact hu
    · exact hv
  have hS : 0 ≤ Geometry.S u := by
    have := hu.1
    unfold Geometry.S
    positivity
  have hsq : Real.sqrt (1-Geometry.C u^2) = Geometry.S u := by
    rw [← Geometry.circle, Real.sqrt_sq hS]
  have he : regular σ p = ⟨a,n,h,b,d,W⟩ := by
    have hsn : Real.sqrt (1-a^2) = n := by
      rw [← show n^2 = 1-a^2 from hn', Real.sqrt_sq hn.le]
    simp only [regular,p,chart,hsn,hsq,← hd]
    rw [← hb,← hW]
  rw [← he]
  apply reduce ho hc hz hs p hp
  rw [he]
  exact ⟨ha,ha',hn,hn',hh,hh'⟩

#print axioms FivePairs.Domain.for_chart
end FivePairs.Domain
