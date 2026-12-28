module

public import Bernstein

@[expose] public section

/-!
# Packing midpoint operations into arbitrary-precision naturals

The high bit of each 64-bit lane is reserved as a guard. Inputs are
nonnegative biased values below 2^63, so adding two cannot carry into an
adjacent lane. The shift is followed by a mask to remove bits imported from
neighboring lanes. This file proves the arithmetic identity and its relation
to the signed floor average.
-/

namespace FivePairs.Packed

abbrev Lane := ℕ → ℕ

def pack : ℕ → Lane → ℕ
  | 0, _ => 0
  | n+1, p => p 0 + 2^64 * pack n (fun i => p (i+1))

def mask (n : ℕ) := pack n (fun _ => 2^63-1)
def mid (n a b : ℕ) := ((a+b) >>> 1) &&& mask n

theorem pack_add (n : ℕ) (p q : Lane) :
    pack n p + pack n q = pack n (fun i => p i + q i) := by
  induction n generalizing p q with
  | zero => rfl
  | succ n ih =>
    rw [pack,pack,pack,← ih (fun i => p (i+1)) (fun i => q (i+1))]
    ring

private theorem low {x : ℕ} (hx : x < 2^64) (y : ℕ) :
    (x + 2^64*y) % (2^64) = x := by omega

private theorem high {x : ℕ} (hx : x < 2^64) (y : ℕ) :
    (x + 2^64*y) >>> 64 = y := by rw [Nat.shiftRight_eq_div_pow]; omega

private theorem agree {a b : ℕ} (hl : a % (2^64) = b % (2^64))
    (hh : a >>> 64 = b >>> 64) : a = b := by
  rw [Nat.shiftRight_eq_div_pow,Nat.shiftRight_eq_div_pow] at hh
  omega

private theorem half_pack (n : ℕ) (p : Lane) (h : ∀ i < n, p i < 2^64) :
    ((pack n p) >>> 1) &&& mask n = pack n (fun j => p j / 2) := by
  induction n generalizing p with
  | zero => simp [pack,mask]
  | succ n ih =>
    have h0 := h 0 (by omega)
    have hm : 2^63-1 < (2:ℕ)^64 := by decide
    have h₁ : p 0/2 < 2^64 := by omega
    unfold mask
    simp only [pack]
    apply agree
    · rw [Nat.and_mod_two_pow,low hm,low h₁,Nat.and_two_pow_sub_one_eq_mod,
        Nat.shiftRight_eq_div_pow]
      omega
    · rw [Nat.shiftRight_and_distrib,high hm,← Nat.shiftRight_add, Nat.add_comm 1 64,
        Nat.shiftRight_add,high h0,high h₁]
      exact ih _ (fun i hi => h (i+1) (by omega))

/-- A single computation performs n independent midpoint averages. -/
theorem mid_correct (n : ℕ) (p q : Lane)
    (hp : ∀ i < n, p i < 2^63) (hq : ∀ i < n, q i < 2^63) :
    mid n (pack n p) (pack n q) = pack n (fun j => (p j + q j)/2) := by
  rw [mid,pack_add]
  exact half_pack n _ (fun i hi => by have := hp i hi; have := hq i hi; omega)

def encode (x : ℤ) : ℕ := (x + 2^62).toNat

def fits (x : ℤ) := -(2^62 : ℤ) ≤ x ∧ x < 2^62

/-- Biased unsigned arithmetic implements the exact signed floor rule
used in the rounded tensor calculation. -/
theorem encoded_mid (n : ℕ) (p q : ℕ → ℤ)
    (hp : ∀ i < n, fits (p i)) (hq : ∀ i < n, fits (q i)) :
    mid n (pack n (fun i => encode (p i))) (pack n (fun i => encode (q i))) =
      pack n (fun i => encode (Bernstein.average (p i) (q i))) := by
  have hb : ∀ x : ℤ, fits x → encode x < 2^63 := by
    unfold fits encode
    intro x h
    omega
  rw [mid_correct _ _ _ (fun i hi => hb _ (hp i hi)) (fun i hi => hb _ (hq i hi))]
  have hc (k : ℕ) (a b : Lane) (h : ∀ i < k, a i = b i) : pack k a = pack k b := by
    induction k generalizing a b with
    | zero => rfl
    | succ k ih =>
      rw [pack,pack,h 0 (by omega),ih (fun i => a (i+1)) (fun i => b (i+1))
        (fun i hi => h _ (by omega))]
  apply hc
  intro i hi
  have he := hp i hi
  have hf := hq i hi
  unfold fits at he hf
  unfold encode Bernstein.average
  omega

#print axioms FivePairs.Packed.encoded_mid


/-! Testing a whole group of signed controls in one step. -/

def tag (positive : Bool) : ℕ := if positive then 2^63 else 0

private theorem guard_iff (v : ℕ) (positive : Bool) :
    v &&& 2^63 = tag positive ↔ v.testBit 63 = positive := by
  have bit (i : ℕ) : (tag positive).testBit i = (positive && decide (63=i)) := by
    cases positive
    · simp [tag]
    · exact Nat.testBit_two_pow
  constructor
  · intro h
    have hh := congrArg (fun i : ℕ => i.testBit 63) h
    simp only [Nat.testBit_and,Nat.testBit_two_pow,bit] at hh
    simpa using hh
  · intro h
    apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_and,Nat.testBit_two_pow,bit]
    by_cases hi : 63 = i
    · subst i
      rw [h]
    · simp [hi]

private theorem all_guards (n : ℕ) (p : Lane) (positive : Bool)
    (hp : ∀ i < n, p i < 2^64) :
    pack n p &&& pack n (fun _ => 2^63) = pack n (fun _ => tag positive) ↔
      ∀ i < n, (p i).testBit 63 = positive := by
  induction n generalizing p with
  | zero => simp [pack]
  | succ n ih =>
    have h₀ := hp 0 (by omega)
    have h₁ : (2:ℕ)^63 < 2^64 := by decide
    have h₂ : tag positive < 2^64 := by cases positive <;> decide
    have h₃ := ih (fun i => p (i+1)) (fun i hi => hp (i+1) (by omega))
    simp only [pack]
    constructor
    · intro h
      have hl := congrArg (fun z : ℕ => z % (2^64)) h
      have hh := congrArg (fun z : ℕ => z >>> 64) h
      simp only [Nat.and_mod_two_pow,low h₀,low h₁,low h₂,guard_iff] at hl
      simp only [Nat.shiftRight_and_distrib,high h₀,high h₁,high h₂] at hh
      rintro (_|i) hi
      · exact hl
      · exact h₃.mp hh i (by omega)
    · intro h
      apply agree
      · rw [Nat.and_mod_two_pow,low h₀,low h₁,low h₂,guard_iff]
        exact h 0 (by omega)
      · rw [Nat.shiftRight_and_distrib,high h₀,high h₁,high h₂]
        exact h₃.mpr (fun i hi => h (i+1) (by omega))

/-- For a positive sign, adding 2^62-e-1 sets the guard bit exactly
when the control exceeds e. For the other sign, adding 2^62+e clears
the guard bit exactly when the control is below -e. -/
def offset (positive : Bool) (e : ℕ) :=
  if positive then 2^62-e-1 else 2^62+e

def check (positive : Bool) (n e word : ℕ) : Bool :=
  ((word + pack n (fun _ => offset positive e)) &&& pack n (fun _ => 2^63))
    == pack n (fun _ => tag positive)

theorem check_iff (positive : Bool) (n e : ℕ) (p : ℕ → ℤ)
    (he : e < 2^62) (hp : ∀ i < n, fits (p i)) :
    check positive n e (pack n (fun i => encode (p i))) = true ↔
      ∀ i < n, (e : ℤ) < (if positive then p i else -p i) := by
  have h (i : ℕ) (hi : i < n) : encode (p i) + offset positive e < 2^64 := by
    have h₀ := hp i hi
    unfold fits at h₀
    unfold offset encode
    split <;> omega
  rw [check,beq_iff_eq,pack_add,all_guards _ _ _ h]
  have hg (i : ℕ) (hi : i < n) :
      (encode (p i) + offset positive e).testBit 63 = positive ↔
      (e : ℤ) < (if positive then p i else -p i) := by
    have h₀ := hp i hi
    unfold fits at h₀
    rw [Nat.testBit_eq_decide_div_mod_eq]
    cases positive <;> simp [encode,offset] <;> omega
  exact ⟨fun h' i hi => (hg i hi).mp (h' i hi),fun h' i hi => (hg i hi).mpr (h' i hi)⟩

#print axioms FivePairs.Packed.check_iff


/-! Construct the masks in constant expression size. -/

def repeatLane (n k : ℕ) := (((1 <<< (64*n))-1)/((1 <<< 64)-1))*k

private theorem geometric (n : ℕ) :
    1 + (2^64 - 1) * pack n (fun _ => 1) = 2^(64*n) := by
  induction n with
  | zero => simp [pack]
  | succ n ih =>
    rw [Nat.mul_succ,pow_add,← ih,pack]
    norm_num
    ring

theorem repeated (n k : ℕ) : repeatLane n k = pack n (fun _ => k) := by
  have h : (((1:ℕ) <<< (64*n))-1)/((1 <<< 64)-1) = pack n (fun _ => 1) := by
    rw [Nat.shiftLeft_eq,Nat.shiftLeft_eq,one_mul,one_mul,← geometric,Nat.add_sub_cancel_left]
    exact Nat.mul_div_cancel_left _ (by decide)
  rw [repeatLane,h]
  clear h
  induction n with
  | zero => simp [pack]
  | succ n ih =>
    simp only [pack] at *
    rw [add_mul,mul_assoc,ih,one_mul]

def midpoint (n a b : ℕ) := ((a+b) >>> 1) &&& repeatLane n (2^63-1)

def signs (positive : Bool) (n e word : ℕ) : Bool :=
  ((word + repeatLane n (offset positive e)) &&& repeatLane n (2^63))
    == repeatLane n (tag positive)

def encodeLanes (n : ℕ) (p : ℕ → ℤ) := pack n (fun i => encode (p i))

theorem midpoint_correct (n : ℕ) (p q : ℕ → ℤ)
    (hp : ∀ i < n, fits (p i)) (hq : ∀ i < n, fits (q i)) :
    midpoint n (encodeLanes n p) (encodeLanes n q) =
      encodeLanes n (fun i => Bernstein.average (p i) (q i)) := by
  rw [midpoint,repeated]
  exact encoded_mid _ _ _ hp hq

theorem signs_iff (positive : Bool) (n e : ℕ) (p : ℕ → ℤ)
    (he : e < 2^62) (hp : ∀ i < n, fits (p i)) :
    signs positive n e (encodeLanes n p) = true ↔
      ∀ i < n, (e : ℤ) < (if positive then p i else -p i) := by
  simp only [signs,repeated]
  exact check_iff _ _ _ _ he hp

open Bernstein

theorem triangle_fits (d : ℕ) (p : ℕ → ℤ) (j : ℕ)
    (hf : ∀ i, fits (p i)) : fits (triangle average d p j) := by
  induction d generalizing j with
  | zero => exact hf j
  | succ d ih =>
    have h := ih j
    have h' := ih (j+1)
    rw [successor]
    unfold fits at h h' ⊢
    unfold average at h h' ⊢
    omega

/-- Entire rows of n midpoint triangles computed with guarded lanes. -/
theorem triangles (n d : ℕ) (p : ℕ → ℕ → ℤ) (j : ℕ)
    (hf : ∀ i < n, ∀ k, fits (p i k)) :
    triangle (midpoint n) d (fun k => encodeLanes n (fun i => p i k)) j =
      encodeLanes n (fun i => triangle average d (p i) j) := by
  induction d generalizing j with
  | zero => rfl
  | succ d ih =>
    rw [successor, ih, ih, midpoint_correct _ _ _
      (fun i hi => triangle_fits _ _ _ (hf i hi))
      (fun i hi => triangle_fits _ _ _ (hf i hi))]
    simp only [successor]

theorem ends (n d : ℕ) (p : ℕ → ℕ → ℤ) (j : ℕ) (right : Bool)
    (hf : ∀ i < n, ∀ k, fits (p i k)) :
    side (midpoint n) right d (fun k => encodeLanes n (fun i => p i k)) j =
      encodeLanes n (fun i => side average right d (p i) j) := by
  cases right <;> exact triangles n _ _ _ hf

#print axioms FivePairs.Packed.midpoint_correct
#print axioms FivePairs.Packed.signs_iff
#print axioms FivePairs.Packed.ends

end FivePairs.Packed
