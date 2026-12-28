module

public import Rescaled
public import KZero

@[expose] public section

/-!
# Integer certificates on ordinary boxes at slope zero

The proof uses the first four coefficients. A strict quadratic lower
bound for the derivative holds on the whole real line in these boxes.
No claim about the fifth coefficient is needed.
-/

namespace FivePairs.Ordinary
open Rescaled CornerEval

def lit (z : ℤ) : Z := ⟨scale*z,scale*z⟩

theorem literal (z : ℤ) : Covers (lit z) z := by
  simp [Covers, lit]

def zpow (w : Z) : ℕ → Z
  | 0 => lit 1
  | n+1 => zpow w n * w

theorem power {w : Z} {x : ℝ} (h : Covers w x) (n : ℕ) : Covers (zpow w n) (x^n) := by
  induction n with
  | zero => simpa [zpow] using literal 1
  | succ n ih => rw [pow_succ]; exact ih.mul h

def row1 (a b _d _h _W : Z) : Z :=
  lit (-6) * a * b

theorem row1_ok {a b d h W : Z} {A B D H X : ℝ}
    (ha : Covers a A) (hb : Covers b B) (_hd : Covers d D) (_hh : Covers h H) (_hW : Covers W X) :
    Covers (row1 a b d h W) (raw1 A B D H X) := by
  unfold row1 raw1
  simpa only [Int.cast_neg,Int.cast_ofNat,Int.cast_one] using
    (((literal (-6)).mul ha).mul hb)

def row2 (a b d h _W : Z) : Z :=
  lit (-1) * zpow a 3 * zpow d 2 * zpow h 2
    + lit 10 * a * zpow d 2 * zpow h 2
    + lit 1 * zpow a 3 * zpow h 2
    - lit 5 * a * zpow h 2
    + lit 13 * zpow a 2 * zpow b 2
    - lit 4 * zpow b 2
    + lit 1 * zpow a 2
    + lit 3

theorem row2_ok {a b d h W : Z} {A B D H X : ℝ}
    (ha : Covers a A) (hb : Covers b B) (hd : Covers d D) (hh : Covers h H) (_hW : Covers W X) :
    Covers (row2 a b d h W) (raw2 A B D H X) := by
  unfold row2 raw2
  simpa only [Int.cast_neg,Int.cast_ofNat,Int.cast_one] using
    (((((((((((literal (-1)).mul (power ha 3)).mul (power hd 2)).mul (power hh 2)).add
      ((((literal 10).mul ha).mul (power hd 2)).mul (power hh 2))).add
      (((literal 1).mul (power ha 3)).mul (power hh 2))).sub
      (((literal 5).mul ha).mul (power hh 2))).add
      (((literal 13).mul (power ha 2)).mul (power hb 2))).sub
      ((literal 4).mul (power hb 2))).add
      ((literal 1).mul (power ha 2))).add
      (literal 3))

def row3 (a b d h W : Z) : Z :=
  lit 2 * zpow a 3 * d * zpow h 2 * W
    - lit 26 * a * d * zpow h 2 * W
    + lit 5 * zpow a 4 * b * zpow d 2 * zpow h 2
    - lit 19 * zpow a 2 * b * zpow d 2 * zpow h 2
    + lit 14 * b * zpow d 2 * zpow h 2
    - lit 7 * zpow a 4 * b * zpow h 2
    + lit 24 * zpow a 2 * b * zpow h 2
    - lit 5 * b * zpow h 2
    - lit 12 * zpow a 3 * zpow b 3
    + lit 12 * a * zpow b 3
    - lit 2 * zpow a 3 * b
    - lit 10 * a * b

theorem row3_ok {a b d h W : Z} {A B D H X : ℝ}
    (ha : Covers a A) (hb : Covers b B) (hd : Covers d D) (hh : Covers h H) (hW : Covers W X) :
    Covers (row3 a b d h W) (raw3 A B D H X) := by
  unfold row3 raw3
  simpa only [Int.cast_neg,Int.cast_ofNat,Int.cast_one] using
    ((((((((((((((((literal 2).mul (power ha 3)).mul hd).mul (power hh 2)).mul hW).sub
      (((((literal 26).mul ha).mul hd).mul (power hh 2)).mul hW)).add
      (((((literal 5).mul (power ha 4)).mul hb).mul (power hd 2)).mul (power hh 2))).sub
      (((((literal 19).mul (power ha 2)).mul hb).mul (power hd 2)).mul (power hh 2))).add
      ((((literal 14).mul hb).mul (power hd 2)).mul (power hh 2))).sub
      ((((literal 7).mul (power ha 4)).mul hb).mul (power hh 2))).add
      ((((literal 24).mul (power ha 2)).mul hb).mul (power hh 2))).sub
      (((literal 5).mul hb).mul (power hh 2))).sub
      (((literal 12).mul (power ha 3)).mul (power hb 3))).add
      (((literal 12).mul ha).mul (power hb 3))).sub
      (((literal 2).mul (power ha 3)).mul hb)).sub
      (((literal 10).mul ha).mul hb))

def row4 (a b d h W : Z) : Z :=
  lit 16 * a * zpow h 2 * zpow W 2
    - lit 12 * zpow a 4 * b * d * zpow h 2 * W
    + lit 46 * zpow a 2 * b * d * zpow h 2 * W
    - lit 34 * b * d * zpow h 2 * W
    - lit 8 * zpow a 4 * zpow d 4 * zpow h 4
    + lit 16 * zpow a 2 * zpow d 4 * zpow h 4
    - lit 8 * zpow d 4 * zpow h 4
    + lit 12 * zpow a 4 * zpow d 2 * zpow h 4
    - lit 16 * zpow a 2 * zpow d 2 * zpow h 4
    + lit 4 * zpow d 2 * zpow h 4
    - lit 4 * zpow a 4 * zpow h 4
    + lit 8 * zpow a 2 * zpow h 4
    - lit 7 * zpow a 5 * zpow b 2 * zpow d 2 * zpow h 2
    + lit 14 * zpow a 3 * zpow b 2 * zpow d 2 * zpow h 2
    - lit 7 * a * zpow b 2 * zpow d 2 * zpow h 2
    - lit 2 * zpow a 5 * zpow d 2 * zpow h 2
    + lit 2 * zpow a 3 * zpow d 2 * zpow h 2
    + lit 19 * zpow a 5 * zpow b 2 * zpow h 2
    - lit 49 * zpow a 3 * zpow b 2 * zpow h 2
    + lit 30 * a * zpow b 2 * zpow h 2
    + lit 2 * zpow a 5 * zpow h 2
    - lit 10 * a * zpow h 2
    + lit 4 * zpow a 4 * zpow b 4
    - lit 8 * zpow a 2 * zpow b 4
    + lit 4 * zpow b 4
    - lit 3 * zpow a 4 * zpow b 2
    + lit 11 * zpow a 2 * zpow b 2
    - lit 8 * zpow b 2
    - lit 1 * zpow a 4
    + lit 2 * zpow a 2
    + lit 3

theorem row4_ok {a b d h W : Z} {A B D H X : ℝ}
    (ha : Covers a A) (hb : Covers b B) (hd : Covers d D) (hh : Covers h H) (hW : Covers W X) :
    Covers (row4 a b d h W) (raw4 A B D H X) := by
  unfold row4 raw4
  simpa only [Int.cast_neg,Int.cast_ofNat,Int.cast_one] using
    ((((((((((((((((((((((((((((((((((literal 16).mul ha).mul (power hh 2)).mul (power hW 2)).sub
      ((((((literal 12).mul (power ha 4)).mul hb).mul hd).mul (power hh 2)).mul hW)).add
      ((((((literal 46).mul (power ha 2)).mul hb).mul hd).mul (power hh 2)).mul hW)).sub
      (((((literal 34).mul hb).mul hd).mul (power hh 2)).mul hW)).sub
      ((((literal 8).mul (power ha 4)).mul (power hd 4)).mul (power hh 4))).add
      ((((literal 16).mul (power ha 2)).mul (power hd 4)).mul (power hh 4))).sub
      (((literal 8).mul (power hd 4)).mul (power hh 4))).add
      ((((literal 12).mul (power ha 4)).mul (power hd 2)).mul (power hh 4))).sub
      ((((literal 16).mul (power ha 2)).mul (power hd 2)).mul (power hh 4))).add
      (((literal 4).mul (power hd 2)).mul (power hh 4))).sub
      (((literal 4).mul (power ha 4)).mul (power hh 4))).add
      (((literal 8).mul (power ha 2)).mul (power hh 4))).sub
      (((((literal 7).mul (power ha 5)).mul (power hb 2)).mul (power hd 2)).mul (power hh 2))).add
      (((((literal 14).mul (power ha 3)).mul (power hb 2)).mul (power hd 2)).mul (power hh 2))).sub
      (((((literal 7).mul ha).mul (power hb 2)).mul (power hd 2)).mul (power hh 2))).sub
      ((((literal 2).mul (power ha 5)).mul (power hd 2)).mul (power hh 2))).add
      ((((literal 2).mul (power ha 3)).mul (power hd 2)).mul (power hh 2))).add
      ((((literal 19).mul (power ha 5)).mul (power hb 2)).mul (power hh 2))).sub
      ((((literal 49).mul (power ha 3)).mul (power hb 2)).mul (power hh 2))).add
      ((((literal 30).mul ha).mul (power hb 2)).mul (power hh 2))).add
      (((literal 2).mul (power ha 5)).mul (power hh 2))).sub
      (((literal 10).mul ha).mul (power hh 2))).add
      (((literal 4).mul (power ha 4)).mul (power hb 4))).sub
      (((literal 8).mul (power ha 2)).mul (power hb 4))).add
      ((literal 4).mul (power hb 4))).sub
      (((literal 3).mul (power ha 4)).mul (power hb 2))).add
      (((literal 11).mul (power ha 2)).mul (power hb 2))).sub
      ((literal 8).mul (power hb 2))).sub
      ((literal 1).mul (power ha 4))).add
      ((literal 2).mul (power ha 2))).add
      (literal 3))


def bundle (a b d h W : Z) : Inputs :=
  ⟨lit 1,lit 1,row1 a b d h W,row2 a b d h W,row3 a b d h W,row4 a b d h W,lit 0⟩

def passes (w : Inputs) : Bool :=
  decide (0 < w.t.lo ∧ w.jMax^2 < 4*w.t.lo*w.l.lo)

theorem signs {a b d h W : Z} {A n B D H X : ℝ}
    (ha : Covers a A) (hb : Covers b B) (hd : Covers d D)
    (hh : Covers h H) (hW : Covers W X)
    (hn : n^2 = 1-A^2) (hu : A < 1) (hp : 0 < A)
    (pass : passes (bundle a b d h W) = true) :
    Slope.signTest (Slope.Q A n H B D X 0) := by
  obtain ⟨h₁,h₂,h₃,h₄,h₅⟩ := coefficients A n H B D X hn hu hp
  have ok : Valid (bundle a b d h W) 1 (raw1 A B D H X) (raw2 A B D H X)
      (raw3 A B D H X) (raw4 A B D H X) 0 :=
    ⟨by simpa [bundle] using literal 1, by simpa [bundle] using literal 1, row1_ok ha hb hd hh hW,
      row2_ok ha hb hd hh hW,row3_ok ha hb hd hh hW,row4_ok ha hb hd hh hW,by simpa [bundle] using literal 0⟩
  unfold Slope.signTest
  rw [h₁,h₂,h₃,h₄,h₅]
  dsimp only
  intro x _
  -- The finite-segment alternative needs C₅. Use only the discriminant.
  have htest : 0 < (bundle a b d h W).t.lo ∧
      (bundle a b d h W).jMax^2 < 4*(bundle a b d h W).t.lo*(bundle a b d h W).l.lo := by
    exact of_decide_eq_true pass
  have hpos := Rescaling.everywhere
    (show 0 < ((bundle a b d h W).t.lo : ℝ) by exact_mod_cast htest.1)
    (show ((bundle a b d h W).jMax : ℝ)^2 <
      4*(bundle a b d h W).t.lo*(bundle a b d h W).l.lo by exact_mod_cast htest.2) (-|x|)
  have lower := pos_of_mul_pos_right (hpos.trans_le (ok.lower x)) positive.le
  have h := Rescaling.derivative_bound 1 (raw1 A B D H X) (raw2 A B D H X)
    (raw3 A B D H X) (raw4 A B D H X) (raw5 A B D H X) x
  simp only [one_pow,one_mul] at h
  exact lower.trans_le h

def milli (m n : ℤ) : Z := ⟨(scale*m)/1000,-((scale*(-n))/1000)⟩

theorem milli_ok {z : ℝ} (m n : ℤ) (hl : (m:ℝ)/1000 ≤ z) (hu : z ≤ (n:ℝ)/1000) :
    Covers (milli m n) z := by
  have e₁ : (((scale*m)/1000:ℤ):ℝ)*1000 ≤ (scale:ℝ)*m := by
    exact_mod_cast Int.ediv_mul_le (scale*m) (by decide : (1000:ℤ) ≠ 0)
  have e₂ : (((scale*(-n))/1000:ℤ):ℝ)*1000 ≤ (scale:ℝ)*(-n:ℤ) := by
    exact_mod_cast Int.ediv_mul_le (scale*(-n)) (by decide : (1000:ℤ) ≠ 0)
  unfold Covers milli
  simp only [Int.cast_neg] at e₂ ⊢
  constructor
  · linarith only [e₁, mul_le_mul_of_nonneg_left hl positive.le]
  · linarith only [e₂, mul_le_mul_of_nonneg_left hu positive.le]

/-- All obtuse angles and all d,W in the unit interval in absolute value. -/
theorem small {a n b d h W : ℝ} (ha : 0 < a) (ha' : a < 1)
    (hn : n^2 = 1-a^2) (hb : |b| ≤ 1/8) (hd : |d| ≤ 1) (hh : h ∈ Set.Icc (0:ℝ) (1/8))
    (hw : |W| ≤ 1) : Slope.signTest (Slope.Q a n h b d W 0) := by
  rw [abs_le] at hb hd hw
  apply signs (milli_ok 0 1000 (by norm_num; exact ha.le) (by norm_num; exact ha'.le))
    (milli_ok (-125) 125 (by norm_num; linarith [hb.1]) (by norm_num; linarith [hb.2]))
    (milli_ok (-1000) 1000 (by norm_num; linarith [hd.1]) (by norm_num; linarith [hd.2]))
    (milli_ok 0 125 (by norm_num; exact hh.1) (by norm_num; linarith [hh.2]))
    (milli_ok (-1000) 1000 (by norm_num; linarith [hw.1]) (by norm_num; linarith [hw.2]))
    hn ha' ha
  decide +kernel

theorem region {a n b d h W : ℝ} (ha : 0 < a) (ha' : a < 1)
    (hn : n^2 = 1-a^2) (hb : b ∈ Set.Icc (0.28:ℝ) 0.44)
    (hd : d ∈ Set.Icc (-0.6:ℝ) 0) (hw : W ∈ Set.Icc (0.6:ℝ) 1.2)
    (hl : 1/2 ≤ h) (hr : (a ≤ 1/8 ∧ h ≤ 5/8) ∨ (a ≤ 1/16 ∧ h ≤ 3/4)) :
    Slope.signTest (Slope.Q a n h b d W 0) := by
  have B := milli_ok (z := b) 280 440 (by norm_num; linarith [hb.1]) (by norm_num; linarith [hb.2])
  have D := milli_ok (z := d) (-600) 0 (by norm_num; linarith [hd.1]) (by norm_num; exact hd.2)
  have U := milli_ok (z := W) 600 1200 (by norm_num; linarith [hw.1]) (by norm_num; linarith [hw.2])
  rcases hr with ⟨a₁,h₁⟩ | ⟨a₁,h₁⟩
  · apply signs (milli_ok 0 125 (by norm_num; exact ha.le) (by norm_num; linarith)) B D
      (milli_ok 500 625 (by norm_num; linarith) (by norm_num; linarith)) U hn ha' ha
    decide +kernel
  · apply signs (milli_ok 0 63 (by norm_num; exact ha.le) (by norm_num; linarith)) B D
      (milli_ok 500 750 (by norm_num; linarith) (by norm_num; linarith)) U hn ha' ha
    decide +kernel

#print axioms FivePairs.Ordinary.small
#print axioms FivePairs.Ordinary.region
end FivePairs.Ordinary
