module
public import PackedTensor

@[expose] public section

/-!
# From power coefficients to integer Bernstein controls

A tensor monomial contributes an integer numerator at each index, with
a binomial denominator shared by all monomials. We can add the numerators
before the signed division used by `IntegerReplay.Read`. The quotient error
is strictly less than one control unit. All statements use unbounded integers.
-/

noncomputable section
namespace FivePairs.Bernstein

theorem eval_add (d : ℕ) (p q : ℕ → ℝ) (t : ℝ) :
    eval d (fun i => p i + q i) t = eval d p t + eval d q t := by
  induction d generalizing p q with
  | zero => rfl
  | succ d ih =>
    rw [eval_succ,eval_succ d p,eval_succ d q,ih,ih (fun j => p (j+1)) (fun j => q (j+1))]
    unfold mix
    ring

theorem eval_scale (d : ℕ) (p : ℕ → ℝ) (t c : ℝ) :
    eval d (fun i => c * p i) t = c * eval d p t := by
  induction d generalizing p with
  | zero => rfl
  | succ d ih =>
    rw [eval_succ,eval_succ d p,ih,ih (fun j => p (j+1))]
    unfold mix
    ring

theorem eval_const (d : ℕ) (t c : ℝ) : eval d (fun _ => c) t = c := by
  induction d with
  | zero => rfl
  | succ d ih => rw [eval_succ,ih]; unfold mix; ring

theorem choose_eval (n j : ℕ) (t : ℝ) :
    eval n (fun i => (i.choose j : ℝ)) t = (n.choose j : ℝ) * t^j := by
  induction n generalizing j with
  | zero =>
    change (Nat.choose 0 j : ℝ) = _
    cases j with
    | zero => simp
    | succ j => simp [Nat.choose_eq_zero_of_lt]
  | succ n ih =>
    cases j with
    | zero => simp [eval_const]
    | succ j =>
      rw [eval_succ]
      simp only [Nat.choose_succ_succ', Nat.cast_add]
      rw [eval_add _ (fun i => (i.choose j : ℝ)) (fun i => (i.choose (j+1) : ℝ)),ih,ih,
        pow_succ]
      unfold mix
      ring

def numerator (n j i : ℕ) : ℕ := if j ≤ i then (n-j).choose (i-j) else 0

def control (n j i : ℕ) : ℝ := (numerator n j i : ℝ) / n.choose i

theorem control_eq {n j i : ℕ} (hj : j ≤ n) (hi : i ≤ n) :
    control n j i = (1 / (n.choose j : ℝ)) * (i.choose j : ℝ) := by
  by_cases h : j ≤ i
  · have pi : (0 : ℝ) < n.choose i := by exact_mod_cast Nat.choose_pos hi
    have pj : (0 : ℝ) < n.choose j := by exact_mod_cast Nat.choose_pos hj
    rw [control,numerator,ite_eq_left h,one_div,inv_mul_eq_div,div_eq_div_iff pi.ne' pj.ne',
      mul_comm, mul_comm (i.choose j : ℝ)]
    exact_mod_cast (Nat.choose_mul (n:=n) h).symm
  · simp [control,numerator,h,Nat.choose_eq_zero_of_lt (lt_of_not_ge h)]

/-- Exact conversion of a monomial of degree at most n, for every real input. -/
theorem eval_control {n j : ℕ} (hj : j ≤ n) (t : ℝ) :
    eval n (control n j) t = t^j := by
  have pj : (0 : ℝ) < n.choose j := by exact_mod_cast Nat.choose_pos hj
  calc
    _ = eval n (fun i => (1 / (n.choose j : ℝ)) * (i.choose j : ℝ)) t := by
      apply local_eq
      intro k _ hk
      exact control_eq hj (by omega)
    _ = _ := by rw [eval_scale,choose_eval]; field_simp

theorem tensor_scale (ds : List ℕ) (p : Controls ℝ) (x : Params) (c : ℝ) :
    tensor ds (fun js => c * p js) x = c * tensor ds p x := by
  induction ds generalizing p x with
  | nil => rfl
  | cons d ds ih =>
    simp only [tensor,ih]
    exact eval_scale d _ _ _

theorem tensor_add (ds : List ℕ) (p q : Controls ℝ) (x : Params) :
    tensor ds (fun js => p js + q js) x = tensor ds p x + tensor ds q x := by
  induction ds generalizing p q x with
  | nil => rfl
  | cons d ds ih =>
    simp only [tensor,ih]
    exact eval_add d _ _ _

/-- The product of binomial coefficients used in the denominator. -/
def weight : List ℕ → List ℕ → ℕ
  | d::ds, j::js => d.choose j * weight ds js
  | _, _ => 1

theorem weight_pos (ds : List ℕ) : all ds (fun js => 0 < weight ds js) := by
  induction ds with
  | nil => exact Nat.zero_lt_one
  | cons d ds ih =>
    intro j hj
    rw [Packed.all_flat]
    intro i hi
    exact Nat.mul_pos (Nat.choose_pos hj) ((Packed.all_flat _ _).mp ih i hi)

/-- The quotient convention of C# integer division, including negative inputs. -/
theorem trunc_error (a : ℤ) {b : ℤ} (hb : 0 < b) :
    |(a.tdiv b : ℝ) - (a : ℝ) / b| < 1 := by
  have h : b * a.tdiv b - a < b := by
    have hn := Int.tmod_add_mul_tdiv (-a) b
    rw [Int.neg_tdiv,mul_neg] at hn
    linarith only [hn, Int.tmod_lt_of_pos (-a) hb]
  have g : a - b * a.tdiv b < b := by
    linarith only [Int.tmod_add_mul_tdiv a b,Int.tmod_lt_of_pos a hb]
  have hr : (b : ℝ) * (a.tdiv b : ℝ) - a < b := by exact_mod_cast h
  have gr : (a : ℝ) - (b : ℝ) * (a.tdiv b : ℝ) < b := by exact_mod_cast g
  have br : (0 : ℝ) < b := by exact_mod_cast hb
  rw [abs_lt]
  constructor <;> field_simp <;> linarith

def load (ds : List ℕ) (nums : Controls ℤ) : Controls ℤ :=
  fun js => (nums js).tdiv (weight ds js)

def exactControls (ds : List ℕ) (nums : Controls ℤ) : Controls ℝ :=
  fun js => (nums js : ℝ) / weight ds js

/-- Signed integer loading meets the initial error budget for subdivision. -/
theorem close_initial (ds : List ℕ) (nums : Controls ℤ) :
    close ds 1 (exactControls ds nums) (load ds nums) := by
  unfold close
  rw [Packed.all_flat]
  intro i hi
  have hp := (Packed.all_flat _ _).mp (weight_pos ds) i hi
  have hp' : (0 : ℤ) < weight ds (Packed.indices ds i) := by exact_mod_cast hp
  simpa only [load,exactControls,Int.cast_natCast] using (trunc_error (nums _) hp').le


/-- An exponent vector must fit in the prescribed degree of each axis. -/
def fits : List ℕ → (ℕ → ℕ) → Prop
  | [], _ => True
  | d::ds, f => f 0 ≤ d ∧ fits ds (fun k => f (k+1))

def term : List ℕ → (ℕ → ℕ) → Params → ℝ
  | [], _, _ => 1
  | _::ds, f, x => (x 0)^(f 0) * term ds (fun k => f (k+1)) (fun k => x (k+1))

def powerTop : List ℕ → (ℕ → ℕ) → List ℕ → ℕ
  | d::ds, f, j::js => numerator d (f 0) j * powerTop ds (fun k => f (k+1)) js
  | _, _, _ => 1

theorem powerTop_exact (ds : List ℕ) (f : ℕ → ℕ) (hf : fits ds f) (x : Params) :
    tensor ds (fun js => (powerTop ds f js : ℝ) / weight ds js) x = term ds f x := by
  induction ds generalizing f x with
  | nil => simp [tensor,powerTop,weight,term]
  | cons d ds ih =>
    obtain ⟨hf0,hf'⟩ := hf
    let g := fun k => f (k+1)
    let y := fun k => x (k+1)
    have hr (j : ℕ) : tensor ds (fun js =>
        (powerTop (d::ds) f (j::js) : ℝ) / weight (d::ds) (j::js)) y =
        term ds g y * control d (f 0) j := by
      rw [mul_comm,← ih g hf' y,← tensor_scale]
      congr 1
      funext js
      simp only [powerTop,weight,control,Nat.cast_mul,div_eq_mul_inv,mul_inv_rev,g]
      ring
    rw [tensor]
    change eval d (fun j => tensor ds (fun js =>
      (powerTop (d::ds) f (j::js) : ℝ) / weight (d::ds) (j::js)) y) (x 0) = _
    simp only [hr]
    rw [eval_scale,eval_control hf0,mul_comm]
    rfl

/-- A sparse integer polynomial represented as coefficient and exponent pairs.
An overall integer scaling may already be included in the coefficients. -/
abbrev Terms := List (ℤ × (ℕ → ℕ))

def polyTop (ds : List ℕ) : Terms → Controls ℤ
  | [] => fun _ => 0
  | (a,f)::ts => fun js => a * (powerTop ds f js : ℤ) + polyTop ds ts js

def polyValue (ds : List ℕ) : Terms → Params → ℝ
  | [], _ => 0
  | (a,f)::ts, x => a * term ds f x + polyValue ds ts x

theorem polyTop_exact (ds : List ℕ) (ts : Terms) (hf : ∀ t ∈ ts, fits ds t.2) (x : Params) :
    tensor ds (exactControls ds (polyTop ds ts)) x = polyValue ds ts x := by
  induction ts with
  | nil =>
    unfold exactControls
    simpa [polyTop,polyValue] using tensor_scale ds (fun _ => 0) x 0
  | cons t ts ih =>
    obtain ⟨a,f⟩ := t
    have h : fits ds f := hf (a,f) (by simp)
    have h' : ∀ t ∈ ts, fits ds t.2 := fun t ht => hf t (List.mem_cons_of_mem _ ht)
    have e : exactControls ds (polyTop ds ((a,f)::ts)) = fun js =>
        (a : ℝ) * ((powerTop ds f js : ℝ) / weight ds js) +
          exactControls ds (polyTop ds ts) js := by
      funext js
      simp [exactControls,polyTop,add_div,mul_div_assoc]
    rw [e,tensor_add,tensor_scale,powerTop_exact _ _ h,ih h',polyValue]

/-- The polynomial identity and the integer error budget refer to the same
real controls, so the output can feed a rounded subdivision certificate. -/
theorem load_poly (ds : List ℕ) (ts : Terms) (hf : ∀ t ∈ ts, fits ds t.2) :
    ∃ p : Controls ℝ, (∀ x, tensor ds p x = polyValue ds ts x) ∧
        close ds 1 p (load ds (polyTop ds ts)) :=
  ⟨_,polyTop_exact ds ts hf,close_initial ds (polyTop ds ts)⟩

#print axioms FivePairs.Bernstein.load_poly

end FivePairs.Bernstein
