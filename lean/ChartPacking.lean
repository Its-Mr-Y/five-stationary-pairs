module
public import LoadControls

@[expose] public section

/-!
# Kronecker substitution for the Bernstein numerator table

The digits (before carrying) are the signed `polyTop` numerators, **not**
the divided controls. `Packed.indices` puts the last parameter in the
fastest varying position. The sum identity holds even for small radices;
a separate bound is used when recovering individual digits.

For a proposed table `v`, supply the natural number whose lane `i` is
`v i + 2^bits`, least significant lane first, using `bits+1` bits per lane.
`check` checks the exponents, verifies `mass ds ts < 2^bits` to prevent
carries, and compares one integer with the supplied word. The mass bound
is sufficient, not necessary: wider lanes can accommodate cancellation.
`chart_check_sound` recovers each signed lane; `check_exact` connects the
decoded tensor directly to `polyValue`.
-/

namespace FivePairs.Bernstein.ChartPacking
open Finset
open FivePairs.Packed (width indices)

/-- The generating polynomial for the numerator of the power `x^k`. -/
def axis (z d k : ℕ) : ℕ := z^k * (1+z)^(d-k)

theorem sum_numerator (z d k : ℕ) (hk : k ≤ d) :
    ∑ j ∈ range (d+1), numerator d k j * z^j = axis z d k := by
  have hzero : ∑ j ∈ range k, numerator d k j * z^j = 0 := by
    apply sum_eq_zero
    intro j hj
    simp [numerator, not_le.mpr (mem_range.mp hj)]
  conv_lhs => arg 1; rw [show d+1 = k+(d-k+1) by omega]
  rw [sum_range_add,hzero,zero_add,axis,add_comm 1 z,add_pow,mul_sum]
  apply sum_congr rfl
  intro j _
  simp only [numerator,Nat.le_add_right,ite_true,Nat.add_sub_cancel_left,
    pow_add,one_pow,mul_one,Nat.cast_id]
  ac_rfl

/-- The stride of the head axis is the width of the remaining tensor. -/
def monomial (r : ℕ) : List ℕ → (ℕ → ℕ) → ℕ
  | [], _ => 1
  | d::ds, f => axis (r ^ width ds) d (f 0) * monomial r ds (fun i => f (i+1))

/-- Evaluate with integer coefficients; no division or rounding. -/
def evaluate (r : ℕ) (ds : List ℕ) : Terms → ℤ
  | [] => 0
  | (a,f)::ts => a * (monomial r ds f : ℤ) + evaluate r ds ts

private theorem blocks (n w : ℕ) (p : ℕ → ℕ) :
    ∑ i ∈ range (n*w), p i = ∑ j ∈ range n, ∑ k ∈ range w, p (k+w*j) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.succ_mul,sum_range_add,ih,sum_range_succ]
    simp only [mul_comm n w,add_comm (w*n)]

theorem sum_powerTop (r : ℕ) (ds : List ℕ) (f : ℕ → ℕ) (hf : fits ds f) :
    ∑ i ∈ range (width ds), powerTop ds f (indices ds i) * r^i = monomial r ds f := by
  induction ds generalizing f with
  | nil => simp [width,powerTop,monomial]
  | cons d ds ih =>
    obtain ⟨hd,hf'⟩ := hf
    rw [width,blocks,monomial,← sum_numerator _ _ _ hd,
      ← ih (fun i => f (i+1)) hf',sum_mul]
    apply sum_congr rfl
    intro j _
    rw [mul_sum]
    apply sum_congr rfl
    intro k hk
    have h := mem_range.mp hk
    rw [indices,Nat.add_mul_div_left _ _ (Packed.width_pos ds),Nat.div_eq_of_lt h,
      zero_add,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt h,powerTop,pow_add,pow_mul]
    ac_rfl

/-- One integer evaluation gives the generating sum for every lane. -/
theorem sum_polyTop (r : ℕ) (ds : List ℕ) (ts : Terms) (hf : ∀ t ∈ ts, fits ds t.2) :
    ∑ i ∈ range (width ds), polyTop ds ts (indices ds i) * (r : ℤ)^i =
      evaluate r ds ts := by
  induction ts with
  | nil => simp [polyTop,evaluate]
  | cons t ts ih =>
    obtain ⟨a,f⟩ := t
    have h : fits ds f := hf (a,f) (by simp)
    have ht : ∀ t ∈ ts, fits ds t.2 := fun t ht => hf t (List.mem_cons_of_mem _ ht)
    simp only [polyTop,add_mul,sum_add_distrib,ih ht,evaluate,
      ← sum_powerTop r ds f h,Nat.cast_sum,Nat.cast_mul,Nat.cast_pow,mul_sum,mul_assoc]

/-- The four ordinary parameter axes have strides 726, 121, 11, 1. -/
theorem monomial_chart (r : ℕ) (f : ℕ → ℕ) :
    monomial r [9,5,10,10] f =
      axis (r^726) 9 (f 0) * (axis (r^121) 5 (f 1) *
        (axis (r^11) 10 (f 2) * axis r 10 (f 3))) := by
  simp [monomial,width]

/-- A bound for every numerator lane, using the sum of all lanes of
an unsigned monomial (evaluate its generating polynomial at 1). -/
def mass (ds : List ℕ) : Terms → ℕ
  | [] => 0
  | (a,f)::ts => a.natAbs * monomial 1 ds f + mass ds ts

theorem polyTop_bound (ds : List ℕ) (ts : Terms) (hf : ∀ t ∈ ts, fits ds t.2)
    (i : ℕ) (hi : i < width ds) :
    (polyTop ds ts (indices ds i)).natAbs ≤ mass ds ts := by
  induction ts with
  | nil => simp [polyTop,mass]
  | cons t ts ih =>
    obtain ⟨a,f⟩ := t
    have h : fits ds f := hf (a,f) (by simp)
    have ht : ∀ t ∈ ts, fits ds t.2 := fun t ht => hf t (List.mem_cons_of_mem _ ht)
    have hm : powerTop ds f (indices ds i) ≤ monomial 1 ds f := by
      rw [← sum_powerTop 1 ds f h]
      simp only [one_pow,mul_one]
      exact single_le_sum (f := fun j => powerTop ds f (indices ds j))
        (fun _ _ => Nat.zero_le _) (mem_range.mpr hi)
    rw [polyTop,mass]
    refine (Int.natAbs_add_le _ _).trans (Nat.add_le_add ?_ (ih ht))
    rw [Int.natAbs_mul,Int.natAbs_natCast]
    exact Nat.mul_le_mul_left _ hm

private theorem digit (r : ℤ) (hr : 0 < r) (n : ℕ) (p : ℕ → ℤ)
    (hp : ∀ i < n, 0 ≤ p i ∧ p i < r) (i : ℕ) (hi : i < n) :
    (∑ j ∈ range n, p j * r^j) / r^i % r = p i := by
  induction n generalizing i p with
  | zero => omega
  | succ n ih =>
    have h := hp 0 (by omega)
    have hs : (∑ j ∈ range (n+1), p j * r^j) =
        p 0 + r * ∑ j ∈ range n, p (j+1) * r^j := by
      rw [sum_range_succ',pow_zero,mul_one,add_comm,mul_sum]
      apply congrArg (p 0 + ·)
      apply sum_congr rfl
      intro j _
      rw [pow_succ]
      ac_rfl
    rw [hs]
    cases i with
    | zero => rw [pow_zero,Int.ediv_one,Int.add_mul_emod_self_left,Int.emod_eq_of_lt h.1 h.2]
    | succ i =>
      rw [pow_succ',← Int.ediv_ediv_of_nonneg hr.le,Int.add_mul_ediv_left _ _ hr.ne',
        Int.ediv_eq_zero_of_lt h.1 h.2,zero_add]
      exact ih (fun j => p (j+1)) (fun j hj => hp (j+1) (by omega)) i (by omega)

/-- Repeat `b` across `n` lanes of radix `r` without looping over the lanes. -/
def bias (r b n : ℕ) : ℤ :=
  (b : ℤ) * (((r : ℤ)^n - 1) / ((r : ℤ) - 1))

theorem bias_eq (r b n : ℕ) (hr : 1 < r) :
    bias r b n = ∑ i ∈ range n, (b : ℤ) * (r : ℤ)^i := by
  unfold bias
  rw [← mul_geom_sum,Int.mul_ediv_cancel_left _ (by omega),mul_sum]

/-- If the signed lane bound lies strictly within the bias on both sides,
then the single word equality suffices to recover *all* the numerators. -/
theorem table_eq {ds : List ℕ} {ts : Terms} (hf : ∀ t ∈ ts, fits ds t.2)
    {r b w : ℕ} (hr : 1 < r) (hl : mass ds ts ≤ b) (hu : b + mass ds ts < r)
    (hw : evaluate r ds ts + bias r b (width ds) = (w : ℤ))
    (i : ℕ) (hi : i < width ds) :
    (↑(w / r^i % r) : ℤ) - b = polyTop ds ts (indices ds i) := by
  let p := fun j => polyTop ds ts (indices ds j) + (b : ℤ)
  have hp (j : ℕ) (hj : j < width ds) : 0 ≤ p j ∧ p j < r := by
    have h := polyTop_bound ds ts hf j hj
    dsimp only [p]
    omega
  have hsum : (w : ℤ) = ∑ j ∈ range (width ds), p j * (r : ℤ)^j := by
    rw [← hw,← sum_polyTop r ds ts hf,bias_eq _ _ _ hr,← sum_add_distrib]
    simp only [p,add_mul]
  rw [Int.natCast_emod,Int.natCast_ediv,Nat.cast_pow,hsum,digit _ (by omega) _ p hp i hi]
  exact add_sub_cancel_right _ _

/-! Group by exponent before multiplying large integers. In particular,
the full-width basis is multiplied just ten times for the chart, rather
than once per input monomial. The terms need not be sorted. -/

/-- Keep one power of the first variable and drop that exponent. -/
def slice (k : ℕ) : Terms → Terms
  | [] => []
  | (a,f)::ts =>
    if f 0 = k then (a,fun i => f (i+1)) :: slice k ts else slice k ts

private theorem fits_slice (d : ℕ) (ds : List ℕ) (ts : Terms)
    (hf : ∀ t ∈ ts, fits (d::ds) t.2) (k : ℕ) : ∀ t ∈ slice k ts, fits ds t.2 := by
  induction ts with
  | nil => simp [slice]
  | cons t ts ih =>
    obtain ⟨a,f⟩ := t
    have h : fits (d::ds) f := hf (a,f) (by simp)
    have ht := ih (fun t ht => hf t (List.mem_cons_of_mem _ ht))
    rw [slice]
    split
    · simpa only [List.forall_mem_cons] using And.intro h.2 ht
    · exact ht

private theorem evaluate_slices (r d : ℕ) (ds : List ℕ) (ts : Terms)
    (hf : ∀ t ∈ ts, fits (d::ds) t.2) :
    ∑ k ∈ range (d+1), (axis (r^width ds) d k : ℤ) * evaluate r ds (slice k ts) =
      evaluate r (d::ds) ts := by
  induction ts with
  | nil => simp [evaluate,slice]
  | cons t ts ih =>
    obtain ⟨a,f⟩ := t
    have h : fits (d::ds) f := hf (a,f) (by simp)
    have ht := ih (fun t ht => hf t (List.mem_cons_of_mem _ ht))
    have hstep (k : ℕ) : (axis (r^width ds) d k : ℤ) * evaluate r ds (slice k ((a,f)::ts)) =
        (if f 0 = k then a * (monomial r (d::ds) f : ℤ) else 0) +
          (axis (r^width ds) d k : ℤ) * evaluate r ds (slice k ts) := by
      rw [slice]
      split
      next he =>
        subst k
        rw [evaluate,monomial,Nat.cast_mul]
        ring
      next => rw [zero_add]
    simp only [hstep,sum_add_distrib,ht,sum_ite_eq,mem_range,Nat.lt_succ_of_le h.1,
      ite_true,evaluate]

/-- Sum the first `n` exponent groups against their basis factors. -/
def combine (z d : ℕ) (v : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | k+1 => (axis z d k : ℤ) * v k + combine z d v k

private theorem combine_eq (z d : ℕ) (v : ℕ → ℤ) (n : ℕ) :
    combine z d v n = ∑ k ∈ range n, (axis z d k : ℤ) * v k := by
  induction n with
  | zero => simp [combine]
  | succ n ih => rw [combine,sum_range_succ,ih,add_comm]

/-- Group the terms on outer axes; use the direct formula on the last axis. -/
def grouped (r : ℕ) : List ℕ → Terms → ℤ
  | [], ts => evaluate r [] ts
  | [d], ts => evaluate r [d] ts
  | d::e::ds, ts =>
    if ts.isEmpty then 0 else
      combine (r^width (e::ds)) d (fun k => grouped r (e::ds) (slice k ts)) (d+1)

theorem grouped_eq (r : ℕ) (ds : List ℕ) (ts : Terms) (hf : ∀ t ∈ ts, fits ds t.2) :
    grouped r ds ts = evaluate r ds ts := by
  induction ds generalizing ts with
  | nil => rfl
  | cons d ds ih =>
    cases ds with
    | nil => rfl
    | cons e ds =>
      rw [grouped]
      split
      next h => simp [List.isEmpty_iff.mp h,evaluate]
      rw [combine_eq,← evaluate_slices r d (e::ds) ts hf]
      apply sum_congr rfl
      intro k _
      rw [ih _ (fits_slice _ _ _ hf k)]

/-- Computable version of the degree restriction in `LoadControls`. -/
def fitsB : List ℕ → (ℕ → ℕ) → Bool
  | [], _ => true
  | d::ds, f => decide (f 0 ≤ d) && fitsB ds (fun k => f (k+1))

theorem fitsB_iff (ds : List ℕ) (f : ℕ → ℕ) : fitsB ds f = true ↔ fits ds f := by
  induction ds generalizing f with
  | nil => simp [fitsB,fits]
  | cons d ds ih => simp only [fitsB,Bool.and_eq_true,decide_eq_true_eq,ih,fits]

/-- `bits` is the number of magnitude bits; one more bit holds the bias.
For example `bits = 95` uses 96-bit lanes with bias `2^95`. -/
def check (bits : ℕ) (ds : List ℕ) (ts : Terms) (w : ℕ) : Bool :=
  let r := 2^(bits+1)
  let b := 2^bits
  ts.all (fun t => fitsB ds t.2) && decide (mass ds ts < b) &&
    (grouped r ds ts + bias r b (width ds) == (w : ℤ))

theorem check_fits {bits : ℕ} {ds : List ℕ} {ts : Terms} {w : ℕ}
    (hw : check bits ds ts w = true) : ∀ t ∈ ts, fits ds t.2 := by
  simp only [check,Bool.and_eq_true,List.all_eq_true,fitsB_iff] at hw
  exact hw.1.1

/-- Signed numerator read from one biased lane. -/
def read (bits w i : ℕ) : ℤ :=
  (↑((w >>> ((bits+1)*i)) &&& (2^(bits+1)-1)) : ℤ) - ↑(2^bits : ℕ)

theorem check_sound {bits : ℕ} {ds : List ℕ} {ts : Terms} {w : ℕ}
    (hw : check bits ds ts w = true) :
    ∀ i < width ds, read bits w i = polyTop ds ts (indices ds i) := by
  have hf := check_fits hw
  simp only [check,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq,grouped_eq _ _ _ hf] at hw
  intro i hi
  rw [read,Nat.and_two_pow_sub_one_eq_mod,Nat.shiftRight_eq_div_pow,pow_mul]
  apply table_eq hf (Nat.one_lt_two_pow (Nat.succ_ne_zero bits)) hw.1.2.le _ hw.2 i hi
  rw [pow_succ]
  omega

/-- One successful comparison, all 7,260 entries of an ordinary chart row. -/
theorem chart_check_sound {bits w : ℕ} {ts : Terms}
    (hw : check bits [9,5,10,10] ts w = true) :
    ∀ i < 7260, read bits w i = polyTop [9,5,10,10] ts (indices [9,5,10,10] i) := by
  rw [← Packed.parameter_width]
  exact check_sound hw

/-- Position of a multi-index in the same rightmost-fastest layout. -/
def index : List ℕ → List ℕ → ℕ
  | _::ds, j::js => width ds * j + index ds js
  | _, _ => 0

theorem index_indices (ds : List ℕ) (i : ℕ) (hi : i < width ds) :
    index ds (indices ds i) = i := by
  induction ds generalizing i with
  | nil => simp [width] at hi; simp [hi,index]
  | cons d ds ih =>
    rw [indices,index,ih _ (Nat.mod_lt i (Packed.width_pos ds)),Nat.div_add_mod]

/-- Numerator tensor represented by a single word, ready for `load`. -/
def unpack (bits : ℕ) (ds : List ℕ) (w : ℕ) : Controls ℤ :=
  fun js => read bits w (index ds js)

theorem check_unpack {bits : ℕ} {ds : List ℕ} {ts : Terms} {w : ℕ}
    (hw : check bits ds ts w = true) :
    all ds (fun js => unpack bits ds w js = polyTop ds ts js) := by
  rw [Packed.all_flat]
  intro i hi
  rw [unpack,index_indices ds i hi]
  exact check_sound hw i hi

private theorem tensor_congr {ds : List ℕ} {p q : Controls ℝ} (x : Params)
    (h : all ds (fun js => p js = q js)) : tensor ds p x = tensor ds q x := by
  induction ds generalizing p q x with
  | nil => exact h
  | cons d ds ih =>
    rw [tensor,tensor]
    apply local_eq
    intro j _ hj
    exact ih _ (h j (by omega))

/-- A checked word divided by the common binomial weights gives the
exact polynomial at *every* input. `close_initial` applies to this word. -/
theorem check_exact {bits : ℕ} {ds : List ℕ} {ts : Terms} {w : ℕ}
    (hw : check bits ds ts w = true) (x : Params) :
    tensor ds (exactControls ds (unpack bits ds w)) x = polyValue ds ts x := by
  rw [← polyTop_exact ds ts (check_fits hw) x]
  apply tensor_congr
  rw [Packed.all_flat]
  intro i hi
  rw [exactControls,exactControls,(Packed.all_flat _ _).mp (check_unpack hw) i hi]

#print axioms FivePairs.Bernstein.ChartPacking.sum_polyTop
#print axioms FivePairs.Bernstein.ChartPacking.chart_check_sound
#print axioms FivePairs.Bernstein.ChartPacking.check_exact

-- Full-width example: x^9 y^5 z^10 (3 t^9 - 7 t^10) contributes
-- 3 and -4 in the last two lanes, with all other numerators zero.
example : check 95 [9,5,10,10]
    [(-7, fun i => if i = 0 then 9 else if i = 1 then 5 else 10),
     (3, fun i => if i = 0 then 9 else if i = 1 then 5 else if i = 2 then 10 else 9)]
    ((((1 <<< (96*7260))-1)/((1 <<< 96)-1)) * 2^95 - (4 <<< (96*7259)) + (3 <<< (96*7258)))
    = true := by decide +kernel

end FivePairs.Bernstein.ChartPacking
