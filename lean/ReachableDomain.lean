module

public import Reachable
public import ThreeFaces

/-!
Restrict the two E = 1 checks to inputs attainable from an ordinary
exceptional box. The reduction follows Domain.from_corner and
Domain.for_chart, carrying Needed through the change of variables.
-/
@[expose] public section
noncomputable section
namespace FivePairs.Reachable
open Cover Domain LocalLength CornerBatches CornerTables

def Face (σ : ℝ) (j : ℕ) := ∀ q, Inside unitBox q →
    Physical (face σ j q) → Needed (face σ j q) → Bound (face σ j q) 5

theorem full {σ : ℝ} {j : ℕ} {t : Plan} (hv : t.check true unitBox = true)
    (ht : t.AtLeaves (Test (face σ j) true) unitBox) : Face σ j := by
  intro q hq phys _
  rcases t.cover hv ht hq with ⟨k,cell,h,hp'⟩ | ⟨h,_⟩
  · exact test_bound h hp' phys
  · contradiction

theorem sumFace {sg : ℤ} {p : Plan} {n : ℕ} (ht : p.check true unitBox = true)
    (hn : (cells unitBox p).length = n) (ok : Done sg p 0 n) : Face sg 2 := by
  intro q hq phys h
  have hc := ok.proof
  rw [batch,List.drop_zero,List.take_of_length_le hn.le] at hc
  exact covered h phys p unitBox hq ht hc

theorem regularFace {sg : ℤ} {j : ℕ} {p : Plan} (ht : p.check true unitBox = true)
    (h0 : Scan.check (Scan.testZero sg j) (Scan.pick 0 unitBox p) = true)
    (h1 : (takeSmall unitBox p).all (CornerTables.test sg j) = true)
    (h2 : p.AtLeaves (rest sg j) unitBox) : Face sg j :=
  full ht (Scan.discharge h0 (restore p unitBox h1 h2))

def Faces := ∀ σ : ℝ, (σ=1 ∨ σ= -1) → ∀ j : ℕ,
    (j=0 ∨ j=1 ∨ j=2 ∨ j=3) → Face σ j

theorem allFaces
    (v5 : corner5.AtLeaves (rest 1 1) unitBox)
    (v2 : Done (-1) corner2 0 1266)
    (v6 : Done 1 corner6 0 844) : Faces := by
  intro σ hs j hj
  rcases hs with rfl | rfl <;> rcases hj with rfl | rfl | rfl | rfl
  · simpa using regularFace check_corner4 Scan.face4 pass4 (by simpa using verified4)
  · simpa using regularFace check_corner5 Scan.face5 pass5 (by simpa using v5)
  · simpa using sumFace check_corner6 count6 v6
  · exact full check_corner7 CornerEval.corner7_verified
  · simpa using regularFace check_corner0 Scan.face0 pass0 (by simpa using verified0)
  · simpa using regularFace check_corner1 Scan.face1 pass1 (by simpa using verified1)
  · simpa using sumFace check_corner2 count2 v2
  · exact full check_corner3 CornerEval.corner3_verified

theorem from_exception (hc : Faces) {σ : ℝ} (hs : σ=1 ∨ σ= -1)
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

  have hn : Needed (regular σ p) := ⟨h.1,h.2.1,Geometry.C_antitone (by norm_num) h.2.2.1⟩
  rw [he] at phys hn ⊢
  exact hc σ hs j hj q hq phys hn

theorem restrict (ho : NormalChecks) (hc : Faces) (hz : AxisCheck)
    {σ : ℝ} (hs : σ=1 ∨ σ= -1) (p : Point) (hp : ∀ i, p i ∈ Set.Icc (0:ℝ) 1)
    (phys : Physical (regular σ p)) : Bound (regular σ p) 5 := by
  obtain ⟨tree,hv,ht⟩ : ∃ tree : Plan, tree.check false unitBox = true ∧
      tree.AtLeaves (Test (regular σ) false) unitBox := by
    rcases hs with rfl | rfl
    · exact ⟨_,check_ordinary0,ho.1⟩
    · exact ⟨_,check_ordinary1,ho.2⟩
  rcases tree.cover hv ht (unit hp) with ⟨_,_,ht',h⟩ | ⟨_,h | h⟩
  · exact test_bound ht' h phys
  · exact from_exception hc hs p hp phys h
  · intro ι _ r s hi hf hg
    exact (hz σ hs p (unit hp) phys h ι r s hi hf hg).trans (by decide)


theorem chartBound (ho : NormalChecks) (hc : Faces) (hz : AxisCheck)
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
  apply restrict ho hc hz hs p hp
  rw [he]
  exact ⟨ha,ha',hn,hn',hh,hh'⟩

theorem upper (ordinary : NormalChecks) (rescaled : Faces) :
    AllLengths 5 ∧ GeometricBound 5 := by
  suffices h : AllLengths 5 from ⟨h,geometric h⟩
  rintro ⟨a,n,h,b,d,W⟩ phys ⟨u,hu,v,hv,σ,hs,hb,hd,hw⟩
  exact chartBound ordinary rescaled NearOpposition.axis phys hu hv hs hb hd hw

#print axioms FivePairs.Reachable.allFaces
#print axioms FivePairs.Reachable.upper
end FivePairs.Reachable
