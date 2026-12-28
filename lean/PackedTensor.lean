module

public import Packed

@[expose] public section

/-!
# Row-major tensor controls and the packed univariate checker

The rightmost axis varies fastest. A degree-d axis has d+1 entries. In
particular the four parameter axes [9,5,10,10] require 7,260 lanes per
fixed control index of the compactified real-line variable.
-/

namespace FivePairs.Packed
open Bernstein

def width : List ℕ → ℕ
  | [] => 1
  | d :: ds => (d+1)*width ds

theorem parameter_width : width [9,5,10,10] = 7260 := by decide

theorem width_pos (ds : List ℕ) : 0 < width ds := by
  induction ds with
  | nil => exact Nat.one_pos
  | cons d ds ih => exact Nat.mul_pos (Nat.succ_pos _) ih

def indices : List ℕ → ℕ → List ℕ
  | [], _ => []
  | _::ds, i => i / width ds :: indices ds (i % width ds)

/-- The flat array visits every relevant index tuple and nothing else. -/
theorem all_flat (ds : List ℕ) (P : List ℕ → Prop) :
    Bernstein.all ds P ↔ ∀ i < width ds, P (indices ds i) := by
  induction ds generalizing P with
  | nil =>
    exact ⟨fun h _ _ => h,fun h => h 0 Nat.one_pos⟩
  | cons d ds ih =>
    have hp := width_pos ds
    constructor
    · intro h i hi
      have hx : i / width ds < d+1 := (Nat.div_lt_iff_lt_mul hp).mpr hi
      exact (ih (fun js => P (i/width ds::js))).mp (h _ (Nat.le_of_lt_succ hx))
        (i % width ds) (Nat.mod_lt i hp)
    · intro h j hj
      apply (ih (fun js => P (j::js))).mpr
      intro k hk
      have hi : k + width ds * j < width (d::ds) := by
        calc
          _ < width ds + width ds * j := Nat.add_lt_add_right hk _
          _ = width ds * (j+1) := by ring
          _ ≤ width ds * (d+1) := Nat.mul_le_mul_left _ (Nat.succ_le_succ hj)
          _ = _ := Nat.mul_comm _ _
      have hv := h _ hi
      rw [indices,Nat.add_mul_div_left _ _ hp,Nat.div_eq_of_lt hk,zero_add,
        Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hk] at hv
      exact hv

def packTensor (ds : List ℕ) (p : Controls ℤ) :=
  encodeLanes (width ds) (fun i => p (indices ds i))

theorem sign_tensor (positive : Bool) (ds : List ℕ) (e : ℕ) (p : Controls ℤ)
    (he : e < 2^62) (hp : Bernstein.all ds (fun js => fits (p js))) :
    signs positive (width ds) e (packTensor ds p) = true ↔
      Bernstein.all ds (fun js => (e:ℝ) < if positive then (p js : ℝ) else -(p js : ℝ)) := by
  rw [packTensor,signs_iff _ _ _ _ he ((all_flat _ _).mp hp),all_flat]
  cases positive <;> simp <;> norm_cast

/-- The row of packed words used before the u-axis recursion. -/
def words (ds : List ℕ) (p : Controls ℤ) : ℕ → ℕ :=
  fun j => packTensor ds (fun js => p (j::js))

def valid (ds : List ℕ) (p : Controls ℤ) : Prop :=
  ∀ j, Bernstein.all ds (fun js => fits (p (j::js)))

theorem words_split {ds : List ℕ} {p : Controls ℤ} (h : valid ds p)
    (right : Bool) (d : ℕ) :
    side (midpoint (width ds)) right d (words ds p) =
      words ds (bisect average right d 0 p) := by
  funext j
  exact ends (width ds) d (fun i k => p (k::indices ds i)) j right
    (fun i hi k => (all_flat _ _).mp (h k) i hi)

theorem valid.split {ds : List ℕ} {p : Controls ℤ} (h : valid ds p)
    (right : Bool) (d : ℕ) : valid ds (bisect average right d 0 p) := by
  intro j
  rw [all_flat]
  intro i hi
  have hf : ∀ k, fits (p (k::indices ds i)) := fun k => (all_flat _ _).mp (h k) i hi
  cases right <;> exact triangle_fits _ _ _ hf

def test (positive : Bool) (n d e : ℕ) (p : ℕ → ℕ) : Bool :=
  decide (e < 2^62) && (List.range (d+1)).all (fun i => signs positive n e (p i))

theorem test_sound {positive : Bool} {ds : List ℕ} {e d : ℕ} {p : Controls ℤ}
    (hp : valid ds p) (h : test positive (width ds) d e (words ds p) = true) :
    Bernstein.all (d::ds) (fun js => (e:ℝ) < if positive then (p js : ℝ) else -(p js : ℝ)) := by
  simp only [test,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true,List.mem_range] at h
  intro j hj
  exact (sign_tensor positive ds e (fun js => p (j::js)) h.1 (hp j)).mp
    (h.2 j (Nat.lt_succ_of_le hj))

#print axioms FivePairs.Packed.sign_tensor
#print axioms FivePairs.Packed.words_split
#print axioms FivePairs.Packed.test_sound


/-- The univariate recursion from IntegerReplay.Sign. Failure to certify
at depth zero results in rejection. Both children use the degree-five
error allowance, including the array of degree four. -/
def verify : ℕ → ℕ → ℕ → (ℕ → ℕ) → (ℕ → ℕ) → Bool
  | depth,n,e,p,q =>
      test true n 4 e q || test true n 5 e p || test false n 5 e p ||
        match depth with
        | 0 => false
        | k+1 =>
          verify k n (e+5) (side (midpoint n) false 5 p) (side (midpoint n) false 4 q) &&
          verify k n (e+5) (side (midpoint n) true 5 p) (side (midpoint n) true 4 q)

theorem verify_sound (depth : ℕ) (ds : List ℕ) {e : ℕ} {p q : Controls ℤ}
    (hp : valid ds p) (hq : valid ds q)
    (h : verify depth (width ds) e (words ds p) (words ds q) = true) :
    Pass (5::ds) (4::ds) (e:ℝ) p q := by
  induction depth generalizing e p q with
  | zero =>
    simp only [verify,Bool.or_eq_true,Bool.false_eq_true,or_false] at h
    rcases h with (h | h) | h
    · exact Pass.increasing (test_sound hq h)
    · exact Pass.positive (test_sound hp h)
    · exact Pass.negative (test_sound hp h)
  | succ depth ih =>
    simp only [verify,Bool.or_eq_true,Bool.and_eq_true] at h
    rcases h with ((h | h) | h) | h
    · exact Pass.increasing (test_sound hq h)
    · exact Pass.positive (test_sound hp h)
    · exact Pass.negative (test_sound hp h)
    · refine Pass.split (ds := []) (es := []) (ds' := ds) (es' := ds)
        (d := 5) (g := 4) rfl ?_
      intro right
      have child : verify depth (width ds) (e+5)
          (words ds (bisect average right 5 0 p)) (words ds (bisect average right 4 0 q)) = true := by
        rw [← words_split hp,← words_split hq]
        cases right
        · exact h.1
        · exact h.2
      simpa using ih (hp.split right 5) (hq.split right 4) child

/-- Given exact tensor identities and an initial integer enclosure, the
boolean computation produces the sign certificate needed by the quintic
root criterion. -/
theorem checked_of_verify (depth : ℕ) (ds : List ℕ) (x : Params)
    (L a b c d e s : ℝ) (table : ℕ → Controls ℝ) (p q : Controls ℤ) (err : ℕ)
    (htable : ∀ j ≤ 5, tensor ds (table j) x = signed L a b c d e s j)
    (hvp : valid ds p) (hvq : valid ds q)
    (hp : close (5::ds) err (rows table 0) p)
    (hq : close (4::ds) err (rows table 1) q)
    (h : verify depth (width ds) err (words ds p) (words ds q) = true) :
    Checked ds x L a b c d e s :=
  ⟨table,p,q,err,htable,hp,hq,verify_sound depth ds hvp hvq h⟩

#print axioms FivePairs.Packed.verify_sound
#print axioms FivePairs.Packed.checked_of_verify

end FivePairs.Packed
