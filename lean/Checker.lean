module

public import Cleared
public import CheckSlopes
public import FastInputs

/-! Two separate interfaces to the full geometric conclusion.
The fast Boolean is evaluated by RunFaces. Its truth is an explicit
hypothesis here, even if the executable reports success. -/

@[expose] public section
namespace FivePairs.Checker
open Domain Cover CornerTables

def faces : Bool :=
  FastInputs.tree bank (-1) 0 unitBox corner0 &&
  FastInputs.tree bank (-1) 1 unitBox corner1 &&
  FastInputs.tree bank (-1) 2 unitBox corner2 &&
  FastInputs.tree bank (-1) 3 unitBox corner3 &&
  FastInputs.tree bank 1 0 unitBox corner4 &&
  FastInputs.tree bank 1 1 unitBox corner5 &&
  FastInputs.tree bank 1 2 unitBox corner6 &&
  FastInputs.tree bank 1 3 unitBox corner7

theorem corners (passed : faces = true) : CornerChecks := by
  simp only [faces,FastInputs.tree_eq,Bool.and_eq_true] at passed
  obtain ⟨⟨⟨⟨⟨⟨⟨p,q⟩,r⟩,_⟩,s⟩,t⟩,u⟩,_⟩ := passed
  exact Rows.Bank.cornerChecks valid p q r s t u

theorem five_of_execution (ordinary : Ordinary.Remaining) (passed : faces = true) :
    AllLengths 5 ∧ GeometricBound 5 :=
  NearOpposition.five_of_signs (Ordinary.restore ordinary) (corners passed)

/-- The cleared real inputs used in the ordinary sign checks. Parameters x
are local coordinates in the box. A positive shift multiplier M is allowed. -/
noncomputable def controls (a h u v σ k s : ℝ) :=
  Clear.row a h (Clear.B u) (Clear.D u v σ) (Clear.E a u v σ)
    (Clear.X u) (Clear.X v) k s

def Certified (x : Bernstein.Params) (a h u v σ k s : ℝ) : Prop :=
  ∃ (M : ℝ) (table : ℕ → Bernstein.Controls ℝ) (p q : Bernstein.Controls ℤ) (e : ℝ),
    0 < M ∧
    (∀ j ≤ 5, Bernstein.tensor [9,5,10,10] (table j) x = M * controls a h u v σ k s j) ∧
    Bernstein.close [5,9,5,10,10] e (Bernstein.rows table 0) p ∧
    Bernstein.close [4,9,5,10,10] e (Bernstein.rows table 1) q ∧
    Bernstein.Pass [5,9,5,10,10] [4,9,5,10,10] e p q

set_option maxHeartbeats 1500000 in
theorem Certified.sign {a h u v σ k s z : ℝ} {x : Bernstein.Params}
    (hc : Certified x a h u v σ k s)
    (hx : ∀ i, x i ∈ Set.Icc (0:ℝ) 1)
    (ha : 0<a) (ha' : a<1) (hu : 0≤u)
    (hz : z ∈ Set.Icc (0:ℝ) 1) :
    let o := chart a h (Geometry.C u) v σ
    let q := Slope.Q o.a o.n o.h o.b o.d o.W k
    Compact.valueChart (q.coeff 8) (q.coeff 7) (q.coeff 6) (q.coeff 5) (q.coeff 4) s z ≠ 0 ∨
    0 < Compact.slopeChart (q.coeff 8) (q.coeff 7) (q.coeff 6) (q.coeff 5) s z := by
  obtain ⟨M,t,p,q,e,hm,htab,hp,hq,pass⟩ := hc
  have hn := Real.sq_sqrt (show 0 ≤ 1-a^2 by nlinarith)
  have he := Clear.identity a h u v σ _ k s hu ha ha' hn
  let o := chart a h (Geometry.C u) v σ
  let Q := Slope.Q o.a o.n o.h o.b o.d o.W k
  have ht : ∀ j ≤ 5, Bernstein.tensor [9,5,10,10] (t j) x =
      Bernstein.signed (M*Clear.weight u v) (Q.coeff 8) (Q.coeff 7) (Q.coeff 6)
        (Q.coeff 5) (Q.coeff 4) s j := by
    intro j hj
    rw [htab j hj,controls,he]
    rcases j with _|_|_|_|_|j <;> simp only [Bernstein.signed,Q,o,chart,mul_assoc]
  exact Bernstein.Checked.signs (ds := [9,5,10,10]) (a := Q.coeff 8)
    (b := Q.coeff 7) (c := Q.coeff 6) (d := Q.coeff 5) (e := Q.coeff 4) (s := s) ⟨t,p,q,e,ht,hp,hq,pass⟩
    (mul_pos hm (Clear.weight_pos u v)) hx hz

/-- Sufficient, independently selectable local coordinates for both
compact charts, at the slope specified by the ordinary tree. -/
theorem test {σ : ℝ} {k : ℕ} {b : Box}
    (cert : ∀ p, Inside b p → Physical (regular σ p) →
      ∀ s : ℝ, (s = 1 ∨ s = -1) → ∃ x : Bernstein.Params,
        (∀ i, x i ∈ Set.Icc (0:ℝ) 1) ∧
          Certified x (p 0) (p 1) (p 2) (p 3) σ (slope false k) s) :
    Test (regular σ) false k b := by
  intro p hp h
  have hu : 0 ≤ p 2 := by
    have hs : 0 < (Cover.scale:ℝ) := by norm_num [Cover.scale]
    exact nonneg_of_mul_nonneg_right (le_trans (by positivity) (hp 2).1) hs
  apply Compact.upward_of_charts
  intro s hs u hu'
  obtain ⟨x,hx,ok⟩ := cert p hp h s hs
  exact ok.sign hx h.1 h.2.1 hu ⟨hu'.1,hu'.2.le⟩

#print axioms FivePairs.Checker.test
#print axioms FivePairs.Checker.corners
#print axioms FivePairs.Checker.Certified.sign
end FivePairs.Checker
