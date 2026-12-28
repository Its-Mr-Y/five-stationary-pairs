module
public import ChartPacking
public import ChartTraversal
public import ChartPolynomial

/-!
# Packed rounding certificates for the ordinary charts

The proposed table is already in traversal format. Widen its 64-bit lanes
and multiply by the four binomial factors one axis at a time. In radix
2^128 two guard tests then check the two sides of the rounding interval
against the exact Kronecker evaluation. No lane-by-lane division is needed.
-/
@[expose] public section
namespace FivePairs.ChartLoad
open Bernstein Finset
open ChartTraversal (dims)
open Packed (Lane width indices)

private abbrev R : ℕ := 2^128
private def lanes (n : ℕ) (p : Lane) := ∑ i ∈ range n, p i * R^i
private def get (w i : ℕ) := (w >>> (128*i)) % R

def copies (n x : ℕ) := Packed.Axis.geom n 128 * x

private theorem copies_eq (n x : ℕ) : copies n x = lanes n (fun _ => x) := by
  have h : R - 1 > 0 := by decide
  simp only [copies,Packed.Axis.geom,Nat.shiftLeft_eq,one_mul,pow_mul,lanes]
  rw [← geom_sum_mul_of_one_le (show 1 ≤ R by decide), Nat.mul_div_cancel _ h, sum_mul]
  simp only [mul_comm x]

private theorem lanes_lt {n : ℕ} {p : Lane} (h : ∀ i < n, p i < R) : lanes n p < R^n := by
  induction n with
  | zero => simp [lanes]
  | succ n ih =>
    have e := ih (fun i hi => h i (by omega))
    rw [lanes,sum_range_succ,pow_succ']
    unfold lanes at e
    have := Nat.mul_le_mul_right (R^n) (show p n + 1 ≤ R from h n (by omega))
    rw [Nat.succ_mul] at this
    omega

private theorem get_lanes {n : ℕ} {p : Lane} (h : ∀ i < n, p i < R) {i : ℕ}
    (hi : i < n) : get (lanes n p) i = p i := by
  rw [get,Nat.shiftRight_eq_div_pow,pow_mul]
  induction n generalizing p i with
  | zero => omega
  | succ n ih =>
    have h0 := h 0 (by omega)
    have hs : lanes (n+1) p = p 0 + R * lanes n (fun j => p (j+1)) := by
      rw [lanes,sum_range_succ',lanes,pow_zero,mul_one,add_comm,mul_sum]
      congr 1
      apply sum_congr rfl
      intro j _
      rw [pow_succ]; ring
    rw [hs]
    cases i with
    | zero => rw [pow_zero,Nat.div_one,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt h0]
    | succ i =>
      rw [pow_succ',← Nat.div_div_eq_div_mul,Nat.add_mul_div_left _ _ (by decide),
        Nat.div_eq_of_lt h0,zero_add]
      exact ih (p:=fun j => p (j+1)) (fun j hj => h _ (by omega)) (by omega)

private theorem get_bit (w i b : ℕ) (hb : b < 128) :
    (get w i).testBit b = w.testBit (128*i+b) := by
  simp [get,Nat.testBit_mod_two_pow,hb,Nat.testBit_shiftRight]

private theorem get_and (w z i : ℕ) : get (w &&& z) i = get w i &&& get z i := by
  rw [get,Nat.shiftRight_and_distrib,Nat.and_mod_two_pow]; rfl

private theorem lanes_of_get {n w : ℕ} (hw : w < R^n) :
    w = lanes n (get w) := by
  have h (i : ℕ) (_ : i < n) : get w i < R := Nat.mod_lt _ (by decide)
  apply Nat.eq_of_testBit_eq
  intro t
  let i := t/128
  let b := t%128
  have hb : b < 128 := Nat.mod_lt _ (by decide)
  have ht : t = 128*i+b := (Nat.div_add_mod t 128).symm
  by_cases hi : i < n
  · rw [ht,← get_bit _ _ _ hb,← get_bit _ _ _ hb,get_lanes h hi]
  · have hl := lanes_lt h
    have he : R^n ≤ 2^t := by
      rw [← pow_mul]; exact Nat.pow_le_pow_right (by decide) (by omega)
    simp only [Nat.testBit_eq_decide_div_mod_eq,Nat.div_eq_of_lt (hw.trans_le he),
      Nat.div_eq_of_lt (hl.trans_le he)]

private theorem lanes_and {n w : ℕ} {p : Lane} (hp : ∀ i < n, p i < R) :
    lanes n p &&& w = lanes n (fun i => p i &&& get w i) := by
  rw [lanes_of_get (Nat.and_le_left.trans_lt (lanes_lt hp))]
  apply sum_congr rfl
  intro i hi
  rw [get_and,get_lanes hp (mem_range.mp hi)]

/-! `spread k d` inserts a gap of `k` lanes after each of `2^d` groups
of `k` lanes. Shifting by whole groups keeps the expression logarithmic. -/

def spread (k : ℕ) : ℕ → ℕ → ℕ
  | 0, w => w &&& ((1 <<< (64*k))-1)
  | d+1, w =>
    let v := spread (2*k) d w
    (v ||| (v <<< (64*k))) &&& Packed.Axis.stripes (2^(d+1)) (2*k) k

private theorem spread_bit (d k w a c b : ℕ) (ha : a < 2^d) (hc : c < 2*k) (hb : b < 64) :
    (spread k d w).testBit (64*(2*k*a+c)+b) = true ↔
    c < k ∧ w.testBit (64*(k*a+c)+b) = true := by
  induction d generalizing a c k with
  | zero =>
    have : a = 0 := by simpa using ha
    subst a
    simp only [spread,Nat.testBit_and,Bool.and_eq_true,Nat.shiftLeft_eq,one_mul,
      Nat.testBit_two_pow_sub_one,decide_eq_true_eq,mul_zero,zero_add]
    rw [and_comm]; exact and_congr_left (fun _ => by omega)
  | succ d ih =>
    have hlt : 2*k*a+c < 2^(d+1)*(2*k) := by
      rw [mul_comm (2^(d+1))]
      have := Nat.mul_le_mul_left (2*k) ha
      rw [Nat.mul_succ] at this
      omega
    rw [spread,Nat.testBit_and,Bool.and_eq_true,Packed.Axis.bit_stripes _ _ _ (by omega)
      (by omega) _ _ hb, Nat.mul_add_mod_self_left,Nat.mod_eq_of_lt hc]
    by_cases h : c < k
    · simp only [h, hlt, true_and, and_true,Nat.testBit_or,Bool.or_eq_true,
        Nat.testBit_shiftLeft,Bool.and_eq_true,decide_eq_true_eq]
      rw [pow_succ] at ha
      obtain ⟨m,hm,rfl|rfl⟩ : ∃ m < 2^d, a = 2*m ∨ a = 2*m+1 := ⟨a/2,by omega,by omega⟩
      · rw [show 2*k*(2*m) = 2*(2*k)*m by ring,ih _ _ _ hm (by omega),
          show k*(2*m) = 2*k*m by ring]
        simp only [hc,true_and]
        refine ⟨?_,Or.inl⟩
        rintro (e|⟨ht,e⟩)
        · exact e
        cases m with
        | zero => simp only [mul_zero] at ht; omega
        | succ m =>
          rw [show 64*(2*(2*k)*(m+1)+c)+b-64*k = 64*(2*(2*k)*m+(3*k+c))+b by
            rw [Nat.mul_succ]; omega,ih _ _ _ (by omega) (by omega)] at e
          omega
      · rw [show 2*k*(2*m+1)+c = 2*(2*k)*m+(2*k+c) by ring,ih _ _ _ hm (by omega),
          show 64*(2*(2*k)*m+(2*k+c))+b-64*k = 64*(2*(2*k)*m+(k+c))+b by omega,
          ih _ _ _ hm (by omega), show k*(2*m+1)+c = 2*k*m+(k+c) by ring]
        simp [show k+c < 2*k by omega, show 64*(2*(2*k)*m+(2*k+c))+b ≥ 64*k by omega]
    · simp [h]

def small (w i : ℕ) := (w >>> (64*i)) % 2^63

private theorem small_lt (w i : ℕ) : small w i < 2^63 := Nat.mod_lt _ (by decide)

def widen (w : ℕ) := copies 7260 (2^63-1) &&& spread 1 13 w

private theorem widen_eq (w : ℕ) : widen w = lanes 7260 (small w) := by
  rw [widen,copies_eq,lanes_and (by intros; decide)]
  apply sum_congr rfl
  intro i hi
  have he : (2^63-1) &&& get (spread 1 13 w) i = small w i := by
    rw [Nat.and_comm,Nat.and_two_pow_sub_one_eq_mod]
    apply Nat.eq_of_testBit_eq
    intro b
    by_cases hb : b < 63
    · rw [Nat.testBit_mod_two_pow,get_bit _ _ _ (by omega),small,Nat.testBit_mod_two_pow,
        Nat.testBit_shiftRight,Bool.eq_iff_iff]
      have g := spread_bit 13 1 w i 0 b (by have := mem_range.mp hi; omega) (by decide) (by omega)
      simpa [hb,show 128*i = 64*(2*i) by ring] using g
    · simp only [small,Nat.testBit_mod_two_pow,hb,decide_false,Bool.false_and]
  exact congrArg (· * R^i) he

/-- Signed controls represented by the low 63 bits of each 64-bit lane. -/
def controls (w : ℕ) : Controls ℤ := fun js =>
  (small w (ChartPacking.index dims js) : ℤ) - 2^62

private theorem controls_flat (w i : ℕ) (hi : i < width dims) :
    controls w (indices dims i) = (small w i : ℤ) - 2^62 := by
  rw [controls,ChartPacking.index_indices dims i hi]

theorem valid (w : ℕ) : Bernstein.all dims (fun js => Packed.fits (controls w js)) := by
  rw [Packed.all_flat]
  intro i hi
  rw [controls_flat w i hi,Packed.fits]
  have := small_lt w i
  omega

private theorem agree {a b : ℕ} (hl : a % 2^64 = b % 2^64) (hh : a >>> 64 = b >>> 64) :
    a = b := by
  rw [Nat.shiftRight_eq_div_pow,Nat.shiftRight_eq_div_pow] at hh
  omega

private theorem mask_eq (n w i : ℕ) :
    (w >>> (64*i)) &&& Packed.pack n (fun _ => 2^63-1) =
      Packed.pack n (fun j => small w (i+j)) := by
  induction n generalizing i with
  | zero => simp [Packed.pack]
  | succ n ih =>
    have hb := small_lt w i
    simp only [Packed.pack,add_zero]
    apply agree
    · rw [Nat.and_mod_two_pow,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (by decide :
        2^63-1 < (2:ℕ)^64),Nat.and_two_pow_sub_one_eq_mod]
      unfold small at *
      omega
    · rw [Nat.shiftRight_and_distrib,← Nat.shiftRight_add,← Nat.mul_succ]
      have h (x y : ℕ) (hx : x < 2^64) : (x + 2^64*y) >>> 64 = y := by
        rw [Nat.shiftRight_eq_div_pow]; omega
      rw [h _ _ (by decide),h _ _ (by omega),ih]
      congr 1
      funext j
      rw [show i+1+j = i+(j+1) by omega]

def clean (w : ℕ) := w &&& Packed.repeatLane 7260 (2^63-1)

theorem clean_eq (w : ℕ) : clean w = Packed.packTensor dims (controls w) := by
  have he := mask_eq 7260 w 0
  simp only [Nat.mul_zero,Nat.shiftRight_zero,zero_add] at he
  rw [clean,Packed.repeated,he,Packed.packTensor,Packed.encodeLanes,show width dims = 7260 by decide]
  suffices hh : ∀ (n : ℕ) (p q : Lane), (∀ i < n, p i = q i) → Packed.pack n p = Packed.pack n q by
    apply hh
    intro i hi
    rw [Packed.encode,controls_flat _ i (by rwa [Packed.parameter_width]),sub_add_cancel,Int.toNat_natCast]
  intro n
  induction n with
  | zero => intros; rfl
  | succ n ih =>
    intro p q hp
    rw [Packed.pack,Packed.pack,hp 0 (by omega),ih (fun i => p (i+1)) (fun i => q (i+1))
      (fun i hi => hp _ (by omega))]

/-! Binomial multiplication. One stripe for each value of an axis;
`k` is its stride, `m` the number of outer blocks. -/

def stripe (m d k j : ℕ) :=
  Packed.Axis.stripes m (2*((d+1)*k)) (2*k) <<< (128*(j*k))

private theorem stripe_index {d k j : ℕ} (hk : 0 < k) (hj : j ≤ d) (i : ℕ) :
    j*k ≤ i ∧ (i-j*k)%((d+1)*k) < k ↔ i/k%(d+1) = j := by
  let r := (d+1)*k
  have hr : (j+1)*k ≤ r := Nat.mul_le_mul_right k (Nat.succ_le_succ hj)
  have hjk : j*k < r := by rw [Nat.succ_mul] at hr; omega
  rw [← Nat.mod_mul_left_div_self]
  change _ ∧ (i-j*k)%r < k ↔ i%r/k = j
  constructor
  · rintro ⟨hle,hlt⟩
    have h : i%r = (i-j*k)%r+j*k := by
      have h' := Nat.add_mod (i-j*k) (j*k) r
      rw [Nat.sub_add_cancel hle,Nat.mod_eq_of_lt hjk,Nat.mod_eq_of_lt (show (i-j*k)%r+j*k < r by
        rw [Nat.succ_mul] at hr; omega)] at h'
      exact h'
    rw [h,Nat.add_mul_div_right _ _ hk,Nat.div_eq_of_lt hlt,zero_add]
  · intro h
    have hle : j*k ≤ i%r := by rw [← h]; exact Nat.div_mul_le_self _ _
    have he : i-j*k = i%r-j*k + r*(i/r) := by have := Nat.mod_add_div i r; omega
    refine ⟨hle.trans (Nat.mod_le _ _),?_⟩
    rw [he,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (by have := Nat.mod_lt i (by omega : 0 < r); omega)]
    have := (Nat.div_lt_iff_lt_mul hk).mp (show i%r/k < j+1 by omega)
    rw [Nat.succ_mul] at this
    omega

private theorem get_stripe {m d k j i : ℕ} (hk : 0 < k) (hj : j ≤ d)
    (hi : i < m*((d+1)*k)) :
    get (stripe m d k j) i = if i/k%(d+1) = j then R-1 else 0 := by
  apply Nat.eq_of_testBit_eq
  intro b
  by_cases hb : b < 128
  · have h : ((if i/k%(d+1) = j then R-1 else 0) : ℕ).testBit b = true ↔
        i/k%(d+1) = j := by
      split
      · rw [Nat.testBit_two_pow_sub_one]; simp [*]
      · simp [*]
    rw [Bool.eq_iff_iff,h,get_bit _ _ _ hb,stripe,Nat.testBit_shiftLeft,Bool.and_eq_true,
      decide_eq_true_eq,← stripe_index hk hj]
    by_cases he : j*k ≤ i
    · have hp : k ≤ (d+1)*k := by rw [Nat.succ_mul]; omega
      have hb' : b%64 < 64 := Nat.mod_lt _ (by decide)
      have ht : 128*i+b-128*(j*k) = 64*(2*(i-j*k)+b/64)+b%64 := by omega
      rw [ht,Packed.Axis.bit_stripes _ _ _ (by omega) (by omega) _ _ hb']
      have hd := Nat.mod_mul_right_div_self (2*(i-j*k)+b/64) 2 ((d+1)*k)
      have he' : (2*(i-j*k)+b/64)/2 = i-j*k := by omega
      rw [he'] at hd
      rw [show m*(2*((d+1)*k)) = 2*(m*((d+1)*k)) by ring]
      omega
    · omega
  · have hn : R ≤ 2^b := Nat.pow_le_pow_right (by decide) (by omega)
    rw [Nat.testBit_lt_two_pow ((show get _ _ < R from Nat.mod_lt _ (by decide)).trans_le hn),
      Nat.testBit_lt_two_pow (lt_of_lt_of_le (by split <;> decide) hn)]

/-- Sum disjoint groups after multiplying by their binomial coefficients. -/
def timesAxis (m d k w : ℕ) : ℕ → ℕ
  | 0 => 0
  | j+1 => timesAxis m d k w j + (w &&& stripe m d k j) * d.choose j

private theorem timesAxis_eq {m d k : ℕ} {p : Lane} (hk : 0 < k)
    (hp : ∀ i < m*((d+1)*k), p i < R) :
    timesAxis m d k (lanes (m*((d+1)*k)) p) (d+1) =
      lanes (m*((d+1)*k)) (fun i => p i * d.choose (i/k%(d+1))) := by
  have step (t : ℕ) (ht : t ≤ d+1) : timesAxis m d k (lanes (m*((d+1)*k)) p) t =
      lanes (m*((d+1)*k)) (fun i => if i/k%(d+1) < t then p i * d.choose (i/k%(d+1)) else 0) := by
    induction t with
    | zero => simp [timesAxis,lanes]
    | succ t ih =>
      rw [timesAxis,ih (by omega),lanes_and hp,lanes,lanes,lanes,sum_mul,← sum_add_distrib]
      apply sum_congr rfl
      intro i hi
      rw [get_stripe hk (by omega) (mem_range.mp hi)]
      by_cases h : i/k%(d+1) = t
      · rw [ite_eq_left h,Nat.and_two_pow_sub_one_eq_mod,Nat.mod_eq_of_lt (hp _ (mem_range.mp hi)),h]
        simp [mul_right_comm]
      · simp only [ite_eq_right h,Nat.and_zero,zero_mul,add_zero,show (i/k%(d+1) < t+1) ↔ i/k%(d+1) < t by omega]
  simpa only [Nat.mod_lt _ (Nat.succ_pos _),ite_true] using step (d+1) le_rfl

def timesWeight (w : ℕ) :=
  let a := timesAxis 1 9 726 w 10
  let h := timesAxis 10 5 121 a 6
  let u := timesAxis 60 10 11 h 11
  timesAxis 660 10 1 u 11

private theorem axis_step {m d k t : ℕ} {p : Lane} (hk : 0 < k) (he : m*((d+1)*k) = 7260)
    (ht : t ≤ 128) (hp : ∀ i < 7260, p i < 2^t) :
    timesAxis m d k (lanes 7260 p) (d+1) =
      lanes 7260 (fun i => p i * d.choose (i/k%(d+1))) ∧
    ∀ i < 7260, p i * d.choose (i/k%(d+1)) < 2^(t+d) := by
  constructor
  · rw [← he]
    apply timesAxis_eq hk
    rw [he]
    exact fun i hi => (hp i hi).trans_le (Nat.pow_le_pow_right (by decide) ht)
  · intro i hi
    rw [pow_add]
    exact (Nat.mul_le_mul_left (p i) (Nat.choose_le_two_pow d _)).trans_lt
      (Nat.mul_lt_mul_of_pos_right (hp i hi) (by positivity))

private def wt (i : ℕ) := weight dims (indices dims i)

private theorem wt_eq (i : ℕ) (hi : i < 7260) : wt i =
    (9:ℕ).choose (i/726%10) * (5:ℕ).choose (i/121%6) * (10:ℕ).choose (i/11%11) *
      (10:ℕ).choose (i/1%11) := by
  change (9:ℕ).choose (i/726) * ((5:ℕ).choose (i%726/121) *
    ((10:ℕ).choose (i%726%121/11) * ((10:ℕ).choose (i%726%121%11/1) * 1))) = _
  rw [show i/726%10 = i/726 by omega,show i/121%6 = i%726/121 by omega,
    show i/11%11 = i%726%121/11 by omega,show i/1%11 = i%726%121%11/1 by omega]
  ring

private theorem weighted {p : Lane} (hp : ∀ i < 7260, p i < 2^63) :
    timesWeight (lanes 7260 p) = lanes 7260 (fun i => p i * wt i) ∧
    ∀ i < 7260, p i * wt i < 2^97 := by
  have a := axis_step (m:=1) (d:=9) (k:=726) (by decide) (by decide) (by decide) hp
  have h := axis_step (m:=10) (d:=5) (k:=121) (by decide) (by decide) (by decide) a.2
  have u := axis_step (m:=60) (d:=10) (k:=11) (by decide) (by decide) (by decide) h.2
  have v := axis_step (m:=660) (d:=10) (k:=1) (by decide) (by decide) (by decide) u.2
  constructor
  · dsimp only [timesWeight]
    rw [a.1,h.1,u.1,v.1]
    apply sum_congr rfl
    intro i hi
    simp only [wt_eq i (mem_range.mp hi),mul_assoc]
  · intro i hi
    rw [wt_eq i hi]
    simpa only [mul_assoc] using v.2 i hi

/-- Packed positive denominators, shared across all slopes and rows. -/
def weights := timesWeight (copies 7260 1)

private theorem weights_eq : weights = lanes 7260 wt ∧ ∀ i < 7260, wt i < 2^97 := by
  rw [weights,copies_eq]
  simpa only [one_mul] using weighted (p:=fun _ => 1) (by intros; decide)

/-! The uncarried residual is `M * numerator - weight * signedControl`.
The two comparisons add, in each lane, `2^127 + weight` to that residual
and its negative respectively. The bounds below exclude both carry and borrow
*before* the packed comparison, even on malicious candidate words. -/

def guards (x : ℤ) : Bool :=
  let mask := copies 7260 (2^127)
  (((mask : ℤ) + x).toNat &&& mask) == mask

def interval (source : ℤ) (w : ℕ) : Bool :=
  let residual := source + 2^62 * (weights : ℤ) - (timesWeight (widen w) : ℤ)
  guards (weights + residual) && guards (weights - residual)

private def series (p : ℕ → ℤ) := ∑ i ∈ range 7260, p i * (R : ℤ)^i

private theorem cast_lanes (p : Lane) : (lanes 7260 p : ℤ) = series (fun i => p i) := by
  simp only [lanes,series,Nat.cast_sum,Nat.cast_mul,Nat.cast_pow]

private theorem guards_sound {p : ℕ → ℤ}
    (hp : ∀ i < 7260, -(2^127 : ℤ) ≤ p i ∧ p i < 2^127) (ok : guards (series p) = true) :
    ∀ i < 7260, 0 ≤ p i := by
  let q := fun i => ((2:ℤ)^127+p i).toNat
  have hq (i : ℕ) (hi : i < 7260) : q i < R := by have := hp i hi; unfold q R; omega
  have he : ((copies 7260 (2^127) : ℤ) + series p).toNat = lanes 7260 q := by
    have he' : (copies 7260 (2^127) : ℤ) + series p = lanes 7260 q := by
      rw [copies_eq,cast_lanes,cast_lanes,series,series,series,← sum_add_distrib]
      apply sum_congr rfl
      intro i hi
      have h := hp i (mem_range.mp hi)
      rw [← add_mul]
      exact congrArg (· * (R:ℤ)^i) (by unfold q; omega)
    rw [he',Int.toNat_natCast]
  intro i hi
  simp only [guards,beq_iff_eq,he] at ok
  rw [copies_eq] at ok
  have hh := congrArg (fun w => (get w i).testBit 127) ok
  rw [get_and,get_lanes hq hi,get_lanes (fun _ _ => by decide) hi,Nat.testBit_and,
    Nat.testBit_two_pow] at hh
  simp only [decide_true,Bool.and_true,Nat.testBit_eq_decide_div_mod_eq,decide_eq_true_eq] at hh
  unfold q at hh
  omega

private theorem series_add (p q : ℕ → ℤ) :
    series p + series q = series (fun i => p i + q i) := by
  simp only [series,add_mul,sum_add_distrib]

private theorem series_sub (p q : ℕ → ℤ) :
    series p - series q = series (fun i => p i - q i) := by
  simp only [series,sub_mul,sum_sub_distrib]

private theorem series_scale (a : ℤ) (p : ℕ → ℤ) :
    a * series p = series (fun i => a * p i) := by
  simp only [series,mul_assoc,mul_sum]

private theorem interval_sound {p : ℕ → ℤ} {w : ℕ}
    (hp : ∀ i < 7260, (p i).natAbs < 2^126) (ok : interval (series p) w = true) :
    ∀ i < 7260, |controls w (indices dims i) * (wt i : ℤ) - p i| ≤ wt i := by
  have hw := weighted (p:=small w) (fun i _ => small_lt w i)
  have hb := weighted (p:=fun _ => 2^62) (by intros; decide)
  simp only [interval,widen_eq,hw.1,weights_eq.1,cast_lanes,series_scale,series_add,
    series_sub,Bool.and_eq_true] at ok
  let r := fun i => p i + 2^62 * (wt i : ℤ) - ↑(small w i * wt i)
  have hl (i : ℕ) (hi : i < 7260) : -(2^127 : ℤ) ≤ wt i + r i ∧ wt i + r i < 2^127 ∧
      -(2^127 : ℤ) ≤ wt i - r i ∧ wt i - r i < 2^127 := by
    have := hp i hi
    have := hw.2 i hi
    have := hb.2 i hi
    have := weights_eq.2 i hi
    unfold r
    omega
  intro i hi
  have h₁ := guards_sound (p:=fun i => wt i + r i)
    (fun i hi => ⟨(hl i hi).1,(hl i hi).2.1⟩) ok.1 i hi
  have h₂ := guards_sound (p:=fun i => wt i - r i)
    (fun i hi => (hl i hi).2.2) ok.2 i hi
  have he : controls w (indices dims i) * (wt i : ℤ) - p i = -r i := by
    rw [controls_flat _ _ hi]
    unfold r
    rw [Nat.cast_mul]; ring
  rw [he,abs_le]; omega

/-- General interface for a row of scaled numerators. `source` is an
unbiased integer evaluation; the guard checks, not a claimed quotient,
are the only computational hypothesis. -/
theorem interval_close {p : Controls ℤ} {source : ℤ} {w : ℕ}
    (sum : ∑ i ∈ range 7260, p (indices dims i) * (2^128:ℤ)^i = source)
    (bound : ∀ i < 7260, (p (indices dims i)).natAbs < 2^126)
    (ok : interval source w = true) :
    close dims 1 (exactControls dims p) (controls w) := by
  have he : series (fun i => p (indices dims i)) = source := by
    simpa only [series,R,Nat.cast_pow,Nat.cast_ofNat] using sum
  rw [← he] at ok
  unfold close
  rw [Packed.all_flat,Packed.parameter_width]
  intro i hi
  have h := interval_sound (p:=fun i => p (indices dims i)) bound ok i hi
  have hw : (0:ℝ) < wt i := by
    exact_mod_cast (Packed.all_flat _ _).mp (weight_pos dims) i hi
  have hr : |(controls w (indices dims i) : ℝ) * wt i - p (indices dims i)| ≤ wt i := by
    exact_mod_cast h
  change |(controls w (indices dims i) : ℝ) - (p (indices dims i) : ℝ) / wt i| ≤ 1
  rw [← mul_div_cancel_right₀ (controls w (indices dims i) : ℝ) hw.ne',← sub_div,
    abs_div,abs_of_pos hw]
  exact (div_le_one hw).mpr hr

/-- `f` is the common shift chosen for all six rows. As in IntegerReplay,
0 through 60 are permitted. Both truncation and nearest rounding work. -/
def checkRow (f : ℕ) (σ : ℤ) (k : ℕ) (s : ℤ) (j w : ℕ) : Bool :=
  (clean w == w) && interval ((2:ℤ)^f *
    ChartPolynomial.factored (ChartPolynomial.kronecker (2^128)) σ k s j) w

theorem checkRow_sound {f k j w : ℕ} {σ s : ℤ} (hf : f ≤ 60)
    (hσ : σ.natAbs = 1) (hs : s.natAbs = 1) (ok : checkRow f σ k s j w = true) :
    close dims 1 (ChartPolynomial.table (2^f) σ k s j) (controls w) ∧
    Bernstein.all dims (fun js => Packed.fits (controls w js)) ∧
    w = Packed.packTensor dims (controls w) := by
  simp only [checkRow,Bool.and_eq_true,beq_iff_eq] at ok
  refine ⟨?_,valid w,ok.1.symm.trans (clean_eq w)⟩
  apply interval_close _ _ ok.2
  · have h := ChartPolynomial.sum_nums ((2:ℕ)^128) (2^f) σ k s j
    rw [Int.natCast_pow] at h
    exact h
  · apply ChartPolynomial.nums_bound _ hσ hs
    rw [Int.natAbs_pow]
    exact Nat.pow_le_pow_right (by decide) hf

/-- Exact input format of `ChartTraversal.fromWords`, with one initial
unit of error. The univariate derivative reuses the last five rows. -/
def check (f : ℕ) (σ : ℤ) (k : ℕ) (s : ℤ) (w : Lane) : Bool :=
  decide (f ≤ 60) && (List.range 6).all (fun j => checkRow f σ k s j (w j))

theorem rootRows {f k : ℕ} {σ s : ℤ} {w : Lane} (hσ : σ.natAbs = 1) (hs : s.natAbs = 1)
    (ok : check f σ k s w = true) :
    ChartTraversal.Encloses dims σ k s Cover.unitBox (ChartTraversal.fromWords 1 w) := by
  simp only [check,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true,List.mem_range] at ok
  have h (j : ℕ) (hj : j ≤ 5) := checkRow_sound ok.1 hσ hs (ok.2 j (by omega))
  apply ChartTraversal.rootRows (M:=((2:ℤ)^f : ℤ)) (table:=ChartPolynomial.table (2^f) σ k s)
    (u:=fun j => controls (w j))
  · positivity
  · exact fun j _ x => ChartPolynomial.tensor_eq _ _ _ _ x j
  · simpa only [Nat.cast_one] using fun j hj => (h j hj).1
  · exact fun j hj => (h j hj).2.1
  · exact fun j hj => (h j hj).2.2

#print axioms FivePairs.ChartLoad.rootRows

/-! ### Producing candidates without external data

The following generator is only a source of hints. `check` independently
verifies the output against the original Kronecker sum. In particular none
of the reciprocal, rounding, or compression code needs to be trusted. -/
namespace Generate

/-- Multiply by the axis LCM divided by the corresponding binomial. -/
def complement (m d k L w : ℕ) : ℕ → ℕ
  | 0 => 0
  | j+1 => complement m d k L w j + (w &&& stripe m d k j) * (L / d.choose j)

def common (w : ℕ) :=
  let a := complement 1 9 726 252 w 10
  let h := complement 10 5 121 10 a 6
  let u := complement 60 10 11 2520 h 11
  complement 660 10 1 2520 u 11

def denominator : ℕ := 252 * 10 * 2520 * 2520

/-- The biased quotient fits 63 bits, hence its common numerator fits 97.
Split that numerator before applying the 67-bit reciprocal so that neither
partial product spills out of its lane. Round to nearest after recombining. -/
def quotient (w : ℕ) :=
  let r := (2^100 + denominator/2) / denominator
  let lo := (w &&& copies 7260 (2^48-1)) * r
  let hi := ((w >>> 48) &&& copies 7260 (2^49-1)) * r
  let q := hi + ((lo >>> 48) &&& copies 7260 (2^80-1)) + copies 7260 (2^51)
  (q >>> 52) &&& copies 7260 (2^63-1)

/-- Reverse the widening network. -/
def compact (k : ℕ) : ℕ → ℕ → ℕ
  | 0, w => w
  | d+1, w => compact (2*k) d
    ((w ||| (w >>> (64*k))) &&& Packed.Axis.stripes (2^d) (4*k) (2*k))

def row (f : ℕ) (σ : ℤ) (k : ℕ) (s : ℤ) (j : ℕ) : ℕ :=
  let source := (2:ℤ)^f * ChartPolynomial.factored (ChartPolynomial.kronecker (2^128)) σ k s j
  let raw := (source + 2^62 * (weights : ℤ)).toNat
  compact 1 13 (quotient (common raw))

end Generate

/-- Shifts from IntegerReplay.Read, the same for both orientations. Only
acceptance by the interval checker matters, not maximality of these hints. -/
def shift : ℕ → ℕ
  | 3 | 4 => 37
  | 7 | 8 => 34
  | 9 | 10 => 28
  | _ => 38

def rows (σ : ℤ) (k : ℕ) (s : ℤ) := Generate.row (shift k) σ k s

/-- The two signs share the same scale and all six Kronecker block sums. -/
def both (σ : ℤ) (k : ℕ) : Bool :=
  check (shift k) σ k 1 (rows σ k 1) && check (shift k) σ k (-1) (rows σ k (-1))

def bank (σ : ℤ) : ChartTraversal.Bank := fun k pos =>
  ChartTraversal.fromWords 1 (rows σ k (if pos then 1 else -1))

theorem ready {σ : ℤ} (hσ : σ.natAbs = 1) (ok : ∀ k < 11, both σ k = true) :
    ChartTraversal.Ready σ (bank σ) := by
  intro k hk pos
  have h := Bool.and_eq_true_iff.mp (ok k hk)
  cases pos
  · simpa [ChartTraversal.sign,bank] using rootRows hσ (by decide) h.2
  · simpa [ChartTraversal.sign,bank] using rootRows hσ (by decide) h.1

set_option Elab.async false

-- Separate declarations bound the lifetime of the kernel's large numeral
-- caches. Each sign pair covers 2 × 6 × 7,260 control lanes.
private theorem plus0 : both 1 0 = true := by decide +kernel
private theorem plus1 : both 1 1 = true := by decide +kernel
private theorem plus2 : both 1 2 = true := by decide +kernel
private theorem plus3 : both 1 3 = true := by decide +kernel
private theorem plus4 : both 1 4 = true := by decide +kernel
private theorem plus5 : both 1 5 = true := by decide +kernel
private theorem plus6 : both 1 6 = true := by decide +kernel
private theorem plus7 : both 1 7 = true := by decide +kernel
private theorem plus8 : both 1 8 = true := by decide +kernel
private theorem plus9 : both 1 9 = true := by decide +kernel
private theorem plus10 : both 1 10 = true := by decide +kernel

/-- All eleven slopes and both compact signs for orientation `1`. -/
theorem readyPlus : ChartTraversal.Ready 1 (bank 1) := by
  have h : ∀ k < 11, both 1 k = true := by
    intro k hk
    interval_cases k
    · exact plus0
    · exact plus1
    · exact plus2
    · exact plus3
    · exact plus4
    · exact plus5
    · exact plus6
    · exact plus7
    · exact plus8
    · exact plus9
    · exact plus10
  simpa using ready (σ:=1) (by decide) h

private theorem minus0 : both (-1) 0 = true := by decide +kernel
private theorem minus1 : both (-1) 1 = true := by decide +kernel
private theorem minus2 : both (-1) 2 = true := by decide +kernel
private theorem minus3 : both (-1) 3 = true := by decide +kernel
private theorem minus4 : both (-1) 4 = true := by decide +kernel
private theorem minus5 : both (-1) 5 = true := by decide +kernel
private theorem minus6 : both (-1) 6 = true := by decide +kernel
private theorem minus7 : both (-1) 7 = true := by decide +kernel
private theorem minus8 : both (-1) 8 = true := by decide +kernel
private theorem minus9 : both (-1) 9 = true := by decide +kernel
private theorem minus10 : both (-1) 10 = true := by decide +kernel

/-- All eleven slopes and both compact signs for orientation `(-1)`. -/
theorem readyMinus : ChartTraversal.Ready (-1) (bank (-1)) := by
  have h : ∀ k < 11, both (-1) k = true := by
    intro k hk
    interval_cases k
    · exact minus0
    · exact minus1
    · exact minus2
    · exact minus3
    · exact minus4
    · exact minus5
    · exact minus6
    · exact minus7
    · exact minus8
    · exact minus9
    · exact minus10
  simpa using ready (σ:=(-1)) (by decide) h

#print axioms FivePairs.ChartLoad.readyPlus
#print axioms FivePairs.ChartLoad.readyMinus

end FivePairs.ChartLoad
