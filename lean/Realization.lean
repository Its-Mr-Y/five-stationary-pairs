module

public import Geometry
public import Sharpness

@[expose] public section

/-!
# Five distinct stationary pairs of points in three-space

All derivative conditions below refer to the squared Euclidean distance divided
by four, expressed in the globally one-to-one parameters of the two parabolas.
The result follows from the symmetric construction alone. It does not use the
proposed bound for arbitrary configurations or external certificate data.
-/

noncomputable section

namespace FivePairs.Geometry

def firstPartial (p q : Frame) (h x y : ℝ) : ℝ :=
  deriv (fun z => energy p q 1 h z y) x

def secondPartial (p q : Frame) (h x y : ℝ) : ℝ :=
  deriv (fun z => energy p q 1 h x z) y

/-- The determinant of the Hessian in the regular parabola parameters. -/
def hessianDet (p q : Frame) (h x y : ℝ) : ℝ :=
  deriv (fun z => firstPartial p q h z y) x * deriv (fun z => secondPartial p q h x z) y -
  deriv (fun z => firstPartial p q h x z) y * deriv (fun z => secondPartial p q h z y) x

def stationaryPair (p q : Frame) (h : ℝ) (u v : Space) : Prop :=
  ∃ x y : ℝ, point p 1 x = u ∧ point q h y = v ∧ stationary p q 1 h x y

theorem stationaryPair_on_parabolas {p q : Frame} {h : ℝ} (hh : 0 < h)
    {u v : Space} (hstat : stationaryPair p q h u v) :
    onParabola p 1 u ∧ onParabola q h v := by
  obtain ⟨x,y,rfl,rfl,_⟩ := hstat
  rw [parametrization p zero_lt_one, parametrization q hh]
  exact ⟨⟨x,rfl,fun _ hy => point_injective p zero_lt_one hy⟩,
    ⟨y,rfl,fun _ hy => point_injective q hh hy⟩⟩

private def pointPairs (p q : Frame) {h : ℝ} (hh : 0 < h) : (ℝ × ℝ) ↪ Space × Space where
  toFun z := (point p 1 z.1, point q h z.2)
  inj' _ _ hz := Prod.ext (point_injective p zero_lt_one (congrArg Prod.fst hz))
    (point_injective q hh (congrArg Prod.snd hz))

theorem symmetric_cubics {h l : ℝ} (hl : h^2 = l) (a n x y : ℝ) :
    F a n h 1 0 0 x y = Construction.F a n l x y ∧
    G a n h 1 0 0 x y = Construction.G a n l x y := by
  unfold F G Construction.F Construction.G Construction.C Construction.S
  rw [hl]
  constructor <;> ring

/-- The symmetric family has exactly the indicated equations at every point,
and the Jacobian from the construction is the determinant of the actual Hessian. -/
theorem realize_equations {a n : ℝ} (ha : 0 < a) (ha' : a < 1)
    (hn : 0 < n) (hn2 : n^2 = 1-a^2) :
    ∃ p q : Frame, Obtuse p q ∧ angle p q = a ∧
      ∀ h l : ℝ, h^2 = l → ∀ x y : ℝ,
        (stationary p q 1 h x y ↔ Construction.F a n l x y = 0 ∧
          Construction.G a n l x y = 0) ∧
        hessianDet p q h x y = Construction.jacobian a n l x y := by
  obtain ⟨p,q,ho,ha₁,hn₁,hb,hd,hw⟩ := symmetric_frames ha ha' hn hn2
  refine ⟨p,q,ho,ha₁,?_⟩
  intro h l hl
  obtain ⟨hu,hb',hd',hw'⟩ := coeffs ho
  rw [ha₁] at hu
  rw [hn₁,hb] at hb'
  rw [hn₁,hd] at hd'
  rw [hw] at hw'
  have hf (x y : ℝ) : firstPartial p q h x y = Construction.F a n l x y :=
    (derivatives hu hb' hd' hw' h x y).1.deriv.trans (symmetric_cubics hl a n x y).1
  have hg (x y : ℝ) : secondPartial p q h x y = Construction.G a n l x y :=
    (derivatives hu hb' hd' hw' h x y).2.deriv.trans (symmetric_cubics hl a n x y).2
  intro x y
  constructor
  · rw [stationary_iff ho, ha₁, hn₁, hb, hd, hw, (symmetric_cubics hl a n x y).1,
      (symmetric_cubics hl a n x y).2]
  · simp only [hessianDet, hf, hg, Construction.jacobian_eq_deriv]

theorem five_at_ratio {a n l : ℝ} (ha : 0 < a) (ha' : a < 1)
    (hn : 0 < n) (hn2 : n^2 = 1-a^2) (hl : 0 < l) (hl' : l < 1)
    (pts : Finset (ℝ × ℝ)) (hcard : pts.card = 5)
    (hm : ∀ x y, (x,y) ∈ pts ↔ Construction.F a n l x y = 0 ∧ Construction.G a n l x y = 0)
    (hj : ∀ p ∈ pts, Construction.jacobian a n l p.1 p.2 ≠ 0) :
    ∃ (p q : Frame) (h : ℝ), Obtuse p q ∧ dot p.u q.u = -a ∧ 0 < h ∧ h < 1 ∧ h^2 = l ∧
      (∃ pairs : Finset (Space × Space), pairs.card = 5 ∧
        ∀ u v : Space, (u,v) ∈ pairs ↔ stationaryPair p q h u v) ∧
      ∀ x y : ℝ, stationary p q 1 h x y → hessianDet p q h x y ≠ 0 := by
  obtain ⟨p,q,ho,ha₁,heq⟩ := realize_equations ha ha' hn hn2
  let h := Real.sqrt l
  have hh : 0 < h := Real.sqrt_pos.mpr hl
  have hh2 : h^2 = l := Real.sq_sqrt hl.le
  have hc : dot p.u q.u = -a := by rw [← ha₁, angle, neg_neg]
  refine ⟨p,q,h,ho,hc,hh,by nlinarith only [hh2,hl'],hh2,?_,?_⟩
  · refine ⟨pts.map (pointPairs p q hh), by rw [Finset.card_map, hcard], ?_⟩
    intro u v
    rw [Finset.mem_map]
    constructor
    · rintro ⟨⟨x,y⟩,hmem,he⟩
      exact ⟨x,y,congrArg Prod.fst he,congrArg Prod.snd he,
        (heq h l hh2 x y).1.mpr ((hm x y).mp hmem)⟩
    · rintro ⟨x,y,rfl,rfl,hstat⟩
      exact ⟨(x,y),(hm x y).mpr ((heq h l hh2 x y).1.mp hstat),rfl⟩
  · intro x y hstat
    rw [(heq h l hh2 x y).2]
    exact hj (x,y) ((hm x y).mpr ((heq h l hh2 x y).1.mp hstat))

/-- At every axis dot product -a with 0 < a < 5/(3√3), two confocal
parabolas in real three-space have exactly five distinct stationary pairs.
Each has nonzero Hessian determinant. -/
theorem five_stationary_pairs {a : ℝ} (ha : 0 < a) (hu : a < 5/(3*Real.sqrt 3)) :
    ∃ (p q : Frame) (h : ℝ), Obtuse p q ∧ dot p.u q.u = -a ∧ 0 < h ∧ h < 1 ∧
      (∃ pairs : Finset (Space × Space), pairs.card = 5 ∧
        ∀ u v : Space, (u,v) ∈ pairs ↔ stationaryPair p q h u v) ∧
      ∀ x y : ℝ, stationary p q 1 h x y → hessianDet p q h x y ≠ 0 := by
  have hs : 0 < Real.sqrt 3 := by positivity
  have hs2 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have ha' : a < 1 := by
    apply hu.trans
    apply (div_lt_one (by positivity : 0 < 3*Real.sqrt 3)).mpr
    nlinarith only [hs,hs2]
  have htt : 3 * Real.sqrt 3 * a < 5 := by
    rw [mul_comm]
    exact (lt_div_iff₀ (by positivity)).mp hu
  let n := Real.sqrt (1-a^2)
  have hn' : 0 < 1-a^2 := by nlinarith
  have hn : 0 < n := Real.sqrt_pos.mpr hn'
  have hn2 : n^2 = 1-a^2 := Real.sq_sqrt hn'.le
  obtain ⟨l,hl,hl',pts,hcard,hm,hj⟩ := Construction.five_simple ha hn hn2 hs hs2 htt
  obtain ⟨p,q,h,ho,hd,hh,hh',_,hpts,hsim⟩ := five_at_ratio ha ha' hn hn2 hl hl' pts hcard hm hj
  exact ⟨p,q,h,ho,hd,hh,hh',hpts,hsim⟩

#print axioms FivePairs.Geometry.five_stationary_pairs

end FivePairs.Geometry
