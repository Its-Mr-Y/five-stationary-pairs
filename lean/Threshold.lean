module

public import Symmetric

@[expose] public section

/-!
# The exact angle threshold for the symmetric orientation

In this file b² = 1, d = W = 0, or the roles of the two axes are exchanged.
The periapsis ratio may vary freely. This restriction on the planes matters.
No claim for other orientations follows from the argument below.

Put A(x) = ax+n. The cubic E has a zero at every off-axis stationary pair.
At such a zero A is positive and P(x) ≤ 0, so x is bounded by the contact c.
The auxiliary polynomial H = A E' − a E is independent of the ratio.
Its derivative is 6n A(x)(nx−a), negative between x and c. At and above
the threshold H(c) ≥ 0. Thus a second root in that interval is impossible.
-/

noncomputable section
namespace FivePairs.Threshold
open Construction

variable {a n s l x y : ℝ}

def A (a n x : ℝ) : ℝ := a*x + n
def H (a n x : ℝ) : ℝ := A a n x * secant a n 0 x x - a*E a n 0 x

theorem H_eq (a n l x : ℝ) :
    H a n x = A a n x * secant a n l x x - a*E a n l x := by
  unfold H A secant E C S
  ring

theorem P_strict (a n : ℝ) : StrictMono (P a n) := by
  intro u v huv
  have he : P a n v - P a n u = (v-u) *
      (u^2+u*v+v^2 + (A a n u)^2 + A a n u*A a n v + (A a n v)^2) := by
    unfold P A
    ring
  apply sub_pos.mp
  rw [he]
  apply mul_pos (sub_pos.mpr huv)
  linarith only [sq_pos_of_ne_zero (sub_ne_zero.mpr huv.ne),
    sq_nonneg (u+v), sq_nonneg (A a n u + A a n v), sq_nonneg (A a n u - A a n v)]

/-- An exact finite-difference identity for the cubic H. -/
theorem H_decreasing (ha : 0 < a) (hn : 0 < n) (hn2 : n^2 = 1-a^2) (hxy : x ≤ y)
    (hx : 0 < A a n x) (hy : n*y < a) : H a n y ≤ H a n x := by
  let w := (x+y)/2
  let T := fun t : ℝ => A a n t * (a-n*t)
  have hid : H a n x - H a n y = n*(y-x)*(T x + 4*T w + T y) := by
    unfold H T w A secant E C S
    linear_combination -(2*a*(x^3-y^3)+3*n*(x^2-y^2))*hn2
  have hT (z : ℝ) (hz : x ≤ z) (hz' : z ≤ y) : 0 < T z := by
    apply mul_pos
    · unfold A at hx ⊢
      linarith only [hx, mul_le_mul_of_nonneg_left hz ha.le]
    · exact sub_pos.mpr ((mul_le_mul_of_nonneg_left hz' hn.le).trans_lt hy)
  have htx := hT x le_rfl hxy
  have htw := hT w (by unfold w; linarith) (by unfold w; linarith)
  have hty := hT y hxy le_rfl
  apply sub_nonneg.mp
  rw [hid]
  exact mul_nonneg (mul_nonneg hn.le (sub_nonneg.mpr hxy)) (by positivity)

/-- At and above 3sa = 5, the contact is no earlier than the positive
root n/(s−a) of the slope quadratic. -/
theorem contact_bound (ha : 0 < a) (hn : 0 < n) (hn2 : n^2 = 1-a^2)
    (hs : 0 < s) (hs2 : s^2 = 3) (hge : 5 ≤ 3*s*a) :
    ∃ c : ℝ, P a n c = 0 ∧ n*c < a ∧ 0 ≤ H a n c := by
  have hc : Continuous (P a n) := by unfold P; fun_prop
  have hp0 : P a n 0 < 0 := by simpa [P] using neg_neg_of_pos (mul_pos hn ha)
  have hp1 : 0 < P a n 1 := by
    unfold P
    linarith only [mul_pos ha hn, sq_nonneg n, sq_nonneg a]
  obtain ⟨c, hci, hp⟩ := intermediate_value_Ioo (zero_le_one' ℝ) hc.continuousOn
    (show (0 : ℝ) ∈ Set.Ioo (P a n 0) (P a n 1) from ⟨hp0,hp1⟩)
  have hc0 := hci.1
  obtain ⟨_,hC,hE⟩ := contact hn2 c
  rw [hp] at hC hE
  have hA : 0 < A a n c := by unfold A; positivity
  have hl : 0 < L a n c := by
    apply pos_of_mul_pos_left _ hA.le
    unfold C at hC
    unfold A
    linarith only [hC, hc0, pow_pos hc0 3]
  have hnc : n*c < a := by
    unfold L at hl
    linarith only [hl, mul_pos hn hc0, mul_pos ha (pow_pos hc0 2)]
  have hd : 0 < s-a := by nlinarith [sq_pos_of_pos hn]
  have hp' : P a n (n/(s-a)) ≤ 0 := by
    rw [test_value hn2 hs2 hd.ne']
    exact div_nonpos_of_nonpos_of_nonneg
      (mul_nonpos_of_nonneg_of_nonpos hn.le (by linarith only [hge])) (pow_pos hd 3).le
  have hlow : n/(s-a) ≤ c := (P_strict a n).le_iff_le.mp (hp'.trans hp.ge)
  have hD : secant a n (L a n c) c c =
      ((s-a)*c-n)*((s+a)*c+n) := by
    unfold secant L
    linear_combination -c^2*hs2 - hn2
  refine ⟨c, hp, hnc, ?_⟩
  rw [H_eq a n (L a n c), hE, mul_zero, sub_zero, hD]
  apply mul_nonneg hA.le
  have hleft := (div_le_iff₀ hd).mp hlow
  exact mul_nonneg (sub_nonneg.mpr (by rw [mul_comm]; exact hleft)) (by positivity)

/-- Every off-axis root belongs to the interval where H decreases. -/
theorem eligible (ha : 0 < a) (hn : 0 < n) (hn2 : n^2 = 1-a^2)
    (hl : 0 ≤ l) (he : E a n l x = 0) (hy : 0 < S a n l x) :
    0 < A a n x ∧ P a n x < 0 := by
  have hax : a*l < 1 := by
    unfold S at hy
    linarith only [mul_pos ha hy, hn2, sq_nonneg (a*x+n)]
  have hA : 0 < A a n x := by
    rcases le_or_gt 0 x with h | h
    · unfold A; positivity
    · have hc : C a n l x < 0 := by
        have h0 : C a n l 0 ≤ 0 := by simpa [C] using neg_nonpos.mpr (mul_nonneg hn.le hl)
        exact (axis_strict n hax h).trans_le h0
      apply pos_of_mul_pos_left _ hy.le
      unfold E at he
      unfold A
      linarith only [hc, he]
  refine ⟨hA, ?_⟩
  rw [← (contact hn2 x).2.1]
  have id : C a n (L a n x) x = E a n l x - 2*A a n x*S a n l x := by
    unfold E C A L S
    ring
  rw [id, he]
  exact sub_neg.mpr (by positivity)

theorem no_two (ha : 0 < a) (hn : 0 < n) (hn2 : n^2 = 1-a^2)
    (hs : 0 < s) (hs2 : s^2 = 3) (hge : 5 ≤ 3*s*a) (hl : 0 ≤ l)
    (hx : E a n l x = 0)
    (hy : E a n l y = 0) (hSy : 0 < S a n l y) (hxy : x < y) : False := by
  obtain ⟨c, hp, hnc, hh⟩ := contact_bound ha hn hn2 hs hs2 hge
  obtain ⟨hA,hP⟩ := eligible ha hn hn2 hl hy hSy
  have hyc : y < c := (P_strict a n).lt_iff_lt.mp (hP.trans_eq hp.symm)
  have hH := hh.trans (H_decreasing ha hn hn2 hyc.le hA hnc)
  rw [H_eq a n l, hy, mul_zero, sub_zero] at hH
  have hD := nonneg_of_mul_nonneg_right hH hA
  have hsec := zero_secant hx hy hxy.ne
  have hdiff : secant a n l y y - secant a n l x y = (y-x)*n*(n*(x+2*y)-3*a) := by
    unfold secant
    linear_combination -(y-x)*(x+2*y)*hn2
  have hneg : n*(x+2*y)-3*a < 0 := by
    linarith only [hnc, mul_lt_mul_of_pos_left hxy hn, mul_lt_mul_of_pos_left hyc hn]
  have hi := mul_neg_of_pos_of_neg (mul_pos (sub_pos.mpr hxy) hn) hneg
  linarith only [hi, hdiff, hD, hsec]

theorem same_abscissa (ha : 0 < a) (hn : 0 < n) (hn2 : n^2 = 1-a^2)
    (hs : 0 < s) (hs2 : s^2 = 3) (hge : 5 ≤ 3*s*a) (hl : 0 ≤ l)
    (hx : E a n l x = 0) (hSx : 0 < S a n l x)
    (hy : E a n l y = 0) (hSy : 0 < S a n l y) : x = y := by
  rcases lt_trichotomy x y with h|h|h
  · exact (no_two ha hn hn2 hs hs2 hge hl hx hy hSy h).elim
  · exact h
  · exact (no_two ha hn hn2 hs hs2 hge hl hy hx hSx h).elim

variable {ι : Type} [Fintype ι]

theorem three (ha : 0 < a) (hn : 0 < n) (hn2 : n^2 = 1-a^2)
    (hs : 0 < s) (hs2 : s^2 = 3) (hge : 5 ≤ 3*s*a) (hl : 0 ≤ l)
    (u v : ι → ℝ) (hi : Function.Injective fun i => (u i,v i))
    (sol : ∀ i, F a n l (u i) (v i) = 0 ∧ G a n l (u i) (v i) = 0) :
    Fintype.card ι ≤ 3 := by
  classical
  let pts := Finset.univ.image (fun i => (u i,v i))
  have hcard : Fintype.card ι = pts.card := (Finset.card_image_of_injective _ hi).symm
  rw [hcard]
  let axis := (Symmetric.axis a n l).roots.toFinset.image (fun z => (z,(0:ℝ)))
  have axis_le : axis.card ≤ (Symmetric.axis a n l).roots.card :=
    Finset.card_image_le.trans (Multiset.toFinset_card_le _)
  have axis_mem (i : ι) (h : v i = 0) : (u i,v i) ∈ axis := by
    have hC : C a n l (u i) = 0 := by simpa [F,h] using (sol i).1
    apply Finset.mem_image.mpr
    refine ⟨u i, ?_, Prod.ext rfl h.symm⟩
    rw [Multiset.mem_toFinset, Polynomial.mem_roots (Symmetric.axis_ne a n l)]
    simpa [Polynomial.IsRoot, Symmetric.axis, C] using hC
  have alt (i : ι) (h : v i ≠ 0) : E a n l (u i) = 0 ∧ 0 < S a n l (u i) ∧
      (v i)^2 = S a n l (u i) := by
    obtain ⟨hv,he⟩ := ((branches a n l (u i) (v i)).mp (sol i)).resolve_left
      (fun eq => h eq.1)
    exact ⟨he,(sq_pos_of_ne_zero h).trans_eq hv,hv⟩
  by_cases h : ∃ i, v i ≠ 0
  · obtain ⟨i,hvi⟩ := h
    obtain ⟨hiE,hiS,hiV⟩ := alt i hvi
    have hax : a*l < 1 := by
      unfold S at hiS
      linarith only [mul_pos ha hiS, hn2, sq_nonneg (a*u i+n)]
    have hc := axis_le.trans (Symmetric.axis_bound n hax)
    let pair : Finset (ℝ × ℝ) := {(u i,v i),(u i,-v i)}
    have hc' : pair.card ≤ 2 := (Finset.card_insert_le _ _).trans (by simp)
    have hsub : pts ⊆ axis ∪ pair := by
      intro p hp
      obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hp
      by_cases hv : v j = 0
      · exact Finset.mem_union_left _ (axis_mem j hv)
      obtain ⟨hjE,hjS,hjV⟩ := alt j hv
      have heq := same_abscissa ha hn hn2 hs hs2 hge hl hjE hjS hiE hiS
      rw [heq] at hjV
      have hsign := sq_eq_sq_iff_eq_or_eq_neg.mp (hjV.trans hiV.symm)
      exact Finset.mem_union_right _ (by simpa [pair,heq] using hsign)
    exact (Finset.card_le_card hsub).trans
      ((Finset.card_union_le axis pair).trans (Nat.add_le_add hc hc'))
  · have hsub : pts ⊆ axis := by
      intro p hp
      obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hp
      exact axis_mem j (by by_contra hj; exact h ⟨j,hj⟩)
    have hdeg : (Symmetric.axis a n l).natDegree ≤ 3 :=
      (((Slope.Top.powX 3).add ((Slope.Top.cx (1-a*l)).raise (by decide : 1 < 3))).sub
        ((Slope.Top.con (n*l)).raise (by decide : 0 < 3))).bound
    exact (Finset.card_le_card hsub).trans
      (axis_le.trans ((Polynomial.card_roots' _).trans hdeg))

/-- The same distinct-root bound as the multiplicity argument, applied
to a product of copies of ℝ indexed by a finite collection of solutions. -/
theorem five (ha : 0 < a) (hn : 0 < n) (hn2 : n^2 = 1-a^2) (hl : 0 ≤ l)
    (u v : ι → ℝ) (hi : Function.Injective fun i => (u i,v i))
    (sol : ∀ i, F a n l (u i) (v i) = 0 ∧ G a n l (u i) (v i) = 0) :
    Fintype.card ι ≤ 5 := by
  classical
  let b := Pi.basisFun ℝ ι
  have hnil (i : ι) : IsNilpotent (u i - algebraMap ℝ ℝ (u i)) := by
    exact ⟨1, by simp⟩
  obtain ⟨hsp,hsup⟩ := Cubic.split_product_with_support (B := fun _ => ℝ) b u u hnil
  have hf : Cubic.cubic u v (Symmetric.f a n l) = 0 := by
    funext i
    simpa [Cubic.cubic, Symmetric.f, Symmetric.axis, F, C] using (sol i).1
  have hg : Cubic.cubic u v (Symmetric.g a n l) = 0 := by
    funext i
    have he : Cubic.cubic u v (Symmetric.g a n l) i = G a n l (u i) (v i) := by
      simp [Cubic.cubic, Symmetric.g, Symmetric.height, G, S]
      ring
    exact he.trans (sol i).2
  have hd := Presentation.char_dvd b u (Cubic.powers v) _
    (Cubic.relations u v _ _ hf hg)
    (Cubic.span u v (Cubic.generated_points u v hi) _ hg 1 (by simp [Symmetric.g]))
  rw [← Matrix.charpoly_natDegree_eq_dim (Algebra.leftMulMatrix b u), hsp.natDegree_eq_card_roots]
  apply Symmetric.five_of_supported ha hn hn2 hl _ hd
  intro t ht
  obtain ⟨i,rfl⟩ := hsup t ht
  exact ⟨v i,sol i⟩

#print axioms FivePairs.Threshold.three

/-- A transverse direction lies in the plane of the two axes and the other
is normal to that plane. Both choices of sign and both orderings are allowed. -/
def Family (b d W : ℝ) : Prop :=
  W = 0 ∧ ((b^2 = 1 ∧ d = 0) ∨ (d^2 = 1 ∧ b = 0))

private theorem signed {b : ℝ} (hb : b^2 = 1) (a n h x y : ℝ) :
    Geometry.F a n h b 0 0 x y = 0 ∧ Geometry.G a n h b 0 0 x y = 0 ↔
    F a n (h^2) (b*x) y = 0 ∧ G a n (h^2) (b*x) y = 0 := by
  have hb0 : b ≠ 0 := by intro he; rw [he] at hb; norm_num at hb
  have hf : F a n (h^2) (b*x) y = b*Geometry.F a n h b 0 0 x y := by
    unfold F C Geometry.F
    linear_combination (b*x^3-n*y^2+n*h^2)*hb
  have hg : G a n (h^2) (b*x) y = Geometry.G a n h b 0 0 x y := by
    unfold G S Geometry.G
    linear_combination a*x^2*y*hb
  rw [hf,hg,mul_eq_zero,or_iff_right hb0]

private theorem swapped {d h : ℝ} (hd : d^2 = 1) (hh : 0 < h) (a n x y : ℝ) :
    Geometry.F a n h 0 d 0 x y = 0 ∧ Geometry.G a n h 0 d 0 x y = 0 ↔
    F a n (h⁻¹^2) (d*(y/h)) (x/h) = 0 ∧ G a n (h⁻¹^2) (d*(y/h)) (x/h) = 0 := by
  rw [← signed hd]
  have hf : Geometry.F a n h 0 d 0 x y = h^3*Geometry.G a n h⁻¹ d 0 0 (y/h) (x/h) := by
    unfold Geometry.F Geometry.G
    field_simp
  have hg : Geometry.G a n h 0 d 0 x y = h^3*Geometry.F a n h⁻¹ d 0 0 (y/h) (x/h) := by
    unfold Geometry.F Geometry.G
    field_simp
  rw [hf,hg,mul_eq_zero,mul_eq_zero,or_iff_right (pow_ne_zero 3 hh.ne'),
    or_iff_right (pow_ne_zero 3 hh.ne'),and_comm]

private theorem family_bound {a n h b d W : ℝ} {m : ℕ}
    (bound : ∀ {l : ℝ}, 0 ≤ l → ∀ u v : ι → ℝ, (Function.Injective fun i => (u i,v i)) →
      (∀ i, F a n l (u i) (v i) = 0 ∧ G a n l (u i) (v i) = 0) → Fintype.card ι ≤ m)
    (hh : 0 < h) (fam : Family b d W)
    (u v : ι → ℝ) (hi : Function.Injective fun i => (u i,v i))
    (sol : ∀ i, Geometry.F a n h b d W (u i) (v i) = 0 ∧
      Geometry.G a n h b d W (u i) (v i) = 0) :
    Fintype.card ι ≤ m := by
  rcases fam with ⟨rfl,⟨hb,rfl⟩ | ⟨hd,rfl⟩⟩
  · have hb0 : b ≠ 0 := by intro he; rw [he] at hb; norm_num at hb
    apply bound (sq_nonneg h) (fun i => b*u i) v _
      (fun i => (signed hb _ _ _ _ _).mp (sol i))
    intro i j he
    exact hi (Prod.ext (mul_left_cancel₀ hb0 (Prod.mk.inj he).1) (Prod.mk.inj he).2)
  · have hd0 : d ≠ 0 := by intro he; rw [he] at hd; norm_num at hd
    apply bound (sq_nonneg h⁻¹) (fun i => d*(v i/h))
      (fun i => u i/h) _ (fun i => (swapped hd hh _ _ _ _).mp (sol i))
    intro i j he
    have hx := (Prod.mk.inj he).2
    have hy := mul_left_cancel₀ hd0 (Prod.mk.inj he).1
    apply hi
    exact Prod.ext ((div_left_inj₀ hh.ne').mp hx) ((div_left_inj₀ hh.ne').mp hy)

/-- At or above the threshold every positive ratio in this family has
at most three distinct stationary pairs. -/
theorem family_three {a n s h b d W : ℝ}
    (ha : 0 < a) (hn : 0 < n) (hn2 : n^2 = 1-a^2)
    (hs : 0 < s) (hs2 : s^2 = 3) (hge : 5 ≤ 3*s*a)
    (hh : 0 < h) (fam : Family b d W)
    (u v : ι → ℝ) (hi : Function.Injective fun i => (u i,v i))
    (sol : ∀ i, Geometry.F a n h b d W (u i) (v i) = 0 ∧
      Geometry.G a n h b d W (u i) (v i) = 0) :
    Fintype.card ι ≤ 3 := by
  exact family_bound (three ha hn hn2 hs hs2 hge) hh fam u v hi sol

/-- At least m distinct stationary pairs occur for some positive scale h. -/
def Attains (m : ℕ) (a n b d W : ℝ) : Prop :=
  ∃ h : ℝ, 0 < h ∧ ∃ u v : Fin m → ℝ, (Function.Injective fun i => (u i,v i)) ∧
    ∀ i, Geometry.F a n h b d W (u i) (v i) = 0 ∧ Geometry.G a n h b d W (u i) (v i) = 0

abbrev AttainsFive := Attains 5

private theorem realize {a n b d W l : ℝ} {m : ℕ} (fam : Family b d W) (hl : 0 < l)
    (pts : Finset (ℝ × ℝ)) (hcard : pts.card = m)
    (hmem : ∀ p ∈ pts, F a n l p.1 p.2 = 0 ∧ G a n l p.1 p.2 = 0) :
    Attains m a n b d W := by
  let e : Fin m ≃ ↥pts := (Fintype.equivFinOfCardEq (by simpa using hcard :
    Fintype.card ↥pts = m)).symm
  let u := fun i => (e i).val.1
  let v := fun i => (e i).val.2
  have sol (i) : F a n l (u i) (v i) = 0 ∧ G a n l (u i) (v i) = 0 :=
    hmem (e i) (e i).property
  have hinj : Function.Injective (fun i => (u i,v i)) :=
    fun _ _ he => e.injective (Subtype.ext he)
  let z := Real.sqrt l
  have hz : 0 < z := Real.sqrt_pos.mpr hl
  have hz2 : z^2 = l := Real.sq_sqrt hl.le
  rcases fam with ⟨rfl,⟨hb,rfl⟩ | ⟨hd,rfl⟩⟩
  · refine ⟨z,hz,fun i => b*u i,v,?_,?_⟩
    · have hb0 : b ≠ 0 := by intro he; rw [he] at hb; norm_num at hb
      intro i j he
      exact hinj (Prod.ext (mul_left_cancel₀ hb0 (Prod.mk.inj he).1) (Prod.mk.inj he).2)
    · intro i
      rw [signed hb, hz2, ← mul_assoc, ← sq, hb, one_mul]
      exact sol i
  · let h := z⁻¹
    have hh : 0 < h := inv_pos.mpr hz
    refine ⟨h, hh, fun i => h*v i, fun i => h*(d*u i), ?_, ?_⟩
    · have hd0 : d ≠ 0 := by intro he; rw [he] at hd; norm_num at hd
      intro i j he
      exact hinj (Prod.ext (mul_left_cancel₀ hd0 (mul_left_cancel₀ hh.ne'
        (Prod.mk.inj he).2)) (mul_left_cancel₀ hh.ne' (Prod.mk.inj he).1))
    · intro i
      rw [swapped hd hh, show h⁻¹ = z by unfold h; rw [inv_inv], hz2,
          mul_div_cancel_left₀ _ hh.ne', mul_div_cancel_left₀ _ hh.ne',
          ← mul_assoc, ← sq, hd, one_mul]
      exact sol i

/-- Exact threshold for five distinct solutions in the stated family.
The periapsis distances are 1 and h² with h chosen freely. -/
theorem threshold_iff {a n s b d W : ℝ} (ha : 0 < a) (hn : 0 < n) (hn2 : n^2 = 1-a^2)
    (hs : 0 < s) (hs2 : s^2 = 3) (fam : Family b d W) :
    AttainsFive a n b d W ↔ 3*s*a < 5 := by
  constructor
  · rintro ⟨h, hh, u, v, hi, sol⟩
    by_contra! hge
    have hcard := family_three ha hn hn2 hs hs2 hge hh fam u v hi sol
    simp at hcard
  intro hlt
  obtain ⟨l,hl,_,pts,hcard,hmem,_⟩ := five_simple ha hn hn2 hs hs2 hlt
  apply realize fam hl pts hcard
  rintro ⟨x,y⟩ hp
  exact (hmem x y).mp hp

/-- Three distinct pairs are always attainable, in particular on the side of
the threshold where `family_three` bounds every configuration by three. -/
theorem attains_three {a n b d W : ℝ} (ha : 0 < a) (hn : 0 < n) (hn2 : n^2 = 1-a^2)
    (fam : Family b d W) : Attains 3 a n b d W := by
  classical
  have ha1 : a < 1 := by nlinarith [sq_pos_of_pos hn]
  have hn1 : n < 1 := by nlinarith [sq_pos_of_pos ha]
  let l := a/2
  have hl : 0 < l := by unfold l; positivity
  have hl1 : l < 1 := by unfold l; linarith
  have hal := (mul_lt_of_lt_one_right ha hl1).trans ha1
  have hnl := (mul_lt_of_lt_one_right hn hl1).trans hn1
  have hc : Continuous (C a n l) := by unfold C; fun_prop
  have h0 : C a n l 0 < 0 := by simpa [C] using neg_neg_of_pos (mul_pos hn hl)
  have h1 : 0 < C a n l 1 := by unfold C; linarith only [hal,hnl]
  obtain ⟨z,hz,hc₀⟩ := intermediate_value_Ioo (zero_le_one' ℝ) hc.continuousOn
    (show (0 : ℝ) ∈ Set.Ioo (C a n l 0) (C a n l 1) from ⟨h0,h1⟩)
  let v := Real.sqrt l
  have hv : 0 < v := Real.sqrt_pos.mpr hl
  have hv' : v ≠ -v := by linarith
  have hs : v^2 = S a n l 0 := by
    rw [show v^2 = l from Real.sq_sqrt hl.le]
    unfold l S
    ring
  have he : E a n l 0 = 0 := by unfold E C S l; ring
  apply realize fam hl {(z,0),(0,v),(0,-v)}
  · simp [Finset.card_insert_of_notMem, hz.1.ne', hv']
  · intro p hp
    simp only [Finset.mem_insert, Finset.mem_singleton] at hp
    rcases hp with rfl|rfl|rfl
    · exact (branches _ _ _ z 0).mpr (Or.inl ⟨rfl,hc₀⟩)
    · exact (branches _ _ _ 0 v).mpr (Or.inr ⟨hs,he⟩)
    · exact (branches _ _ _ 0 (-v)).mpr (Or.inr ⟨by rwa [neg_sq],he⟩)

#print axioms FivePairs.Threshold.family_three
#print axioms FivePairs.Threshold.threshold_iff
#print axioms FivePairs.Threshold.attains_three

/-- Full maximum over all positive ratios, including both possible axis
orderings. The count refers to distinct pairs. -/
theorem maximum {a n s b d W : ℝ} (ha : 0 < a) (hn : 0 < n) (hn2 : n^2 = 1-a^2)
    (hs : 0 < s) (hs2 : s^2 = 3) (fam : Family b d W) :
    let m := if 3*s*a < 5 then 5 else 3
    Attains m a n b d W ∧ ∀ j : ℕ, Attains j a n b d W → j ≤ m := by
  dsimp only
  split
  · rename_i h
    refine ⟨(threshold_iff ha hn hn2 hs hs2 fam).mpr h, ?_⟩
    rintro j ⟨h,hh,u,v,hi,sol⟩
    simpa using family_bound (five ha hn hn2) hh fam u v hi sol
  · rename_i h
    refine ⟨attains_three ha hn hn2 fam, ?_⟩
    rintro j ⟨z,hz,u,v,hi,sol⟩
    simpa using family_three ha hn hn2 hs hs2 (le_of_not_gt h) hz fam u v hi sol

/-- The same result directly in the two independent parameters of the
squared Euclidean distance functions on confocal parabolas. -/
theorem geometric_maximum {p q : Geometry.Frame} (ho : Geometry.Obtuse p q)
    (fam : Family (Geometry.bCoeff p q) (Geometry.dCoeff p q) (Geometry.wCoeff p q)) :
    let m := if Geometry.angle p q < 5/(3*Real.sqrt 3) then 5 else 3
    let attain := fun j : ℕ =>
      ∃ h : ℝ, 0 < h ∧ ∃ u v : Fin j → ℝ, (Function.Injective fun i => (u i,v i)) ∧
        ∀ i, Geometry.stationary p q 1 h (u i) (v i)
    attain m ∧ ∀ j : ℕ, attain j → j ≤ m := by
  obtain ⟨ha,_,hn,hn2⟩ := Geometry.angle_bounds ho
  have hs : 0 < Real.sqrt 3 := by positivity
  have hs2 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hiff : Geometry.angle p q < 5/(3*Real.sqrt 3) ↔ 3*Real.sqrt 3*Geometry.angle p q < 5 := by
    rw [lt_div_iff₀ (by positivity), mul_comm]
  have hm : (if Geometry.angle p q < 5/(3*Real.sqrt 3) then 5 else 3 : ℕ) =
      (if 3*Real.sqrt 3*Geometry.angle p q < 5 then 5 else 3) := by simp only [hiff]
  rw [hm]
  simp only [Geometry.stationary_iff ho]
  exact maximum ha hn hn2 hs hs2 fam

#print axioms FivePairs.Threshold.geometric_maximum

end FivePairs.Threshold
