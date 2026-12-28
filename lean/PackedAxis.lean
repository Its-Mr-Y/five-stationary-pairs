module
public import PackedTensor

@[expose] public section

/-!
# Subdivision at an arbitrary axis inside a packed tensor

Each block has d+1 groups of k lanes. A periodic mask selects the same
group in every block. Aligning each group at the start of its block lets
the packed midpoint calculation act on all other indices simultaneously.
After subdivision the groups are shifted back into their original slots.
-/

namespace FivePairs.Packed
open Bernstein

theorem width_append (xs ys : List ℕ) : width (xs ++ ys) = width xs * width ys := by
  induction xs with
  | nil => simp [width]
  | cons x xs ih => simp [width,ih,mul_assoc]

theorem indices_append (xs ys : List ℕ) (i : ℕ) (h : i < width (xs ++ ys)) :
    indices (xs ++ ys) i = indices xs (i / width ys) ++ indices ys (i % width ys) := by
  induction xs generalizing i with
  | nil => simp [indices,Nat.mod_eq_of_lt (show i < width ys from h)]
  | cons x xs ih =>
    rw [List.cons_append,indices,ih _ (Nat.mod_lt _ (width_pos _)),indices,
      List.cons_append,width_append,Nat.div_div_eq_div_mul,mul_comm (width ys),
      Nat.mod_mul_left_div_self,Nat.mod_mul_left_mod]

namespace Axis

private theorem bit_concat (x y i s : ℕ) (hx : x < 2^s) :
    (x + 2^s * y).testBit i = if i < s then x.testBit i else y.testBit (i-s) := by
  split
  next h =>
    have he : (x + 2^s * y) % 2^s = x := by
      rw [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hx]
    have hb := Nat.testBit_mod_two_pow (x + 2^s * y) s i
    rw [he] at hb
    simpa [h] using hb.symm
  next h =>
    have he : (x + 2^s * y) >>> s = y := by
      rw [Nat.shiftRight_eq_div_pow,Nat.add_mul_div_left _ _ (by positivity),
        Nat.div_eq_of_lt hx,zero_add]
    have hh := Nat.testBit_shiftRight (i:=s) (j:=i-s) (x + 2^s * y)
    rw [he,Nat.add_sub_of_le (by omega : s ≤ i)] at hh
    exact hh.symm

private theorem bit_pack (n : ℕ) (p : Lane) (hp : ∀ i < n, p i < 2^64)
    (i b : ℕ) (hb : b < 64) :
    (pack n p).testBit (64*i+b) = true ↔ i < n ∧ (p i).testBit b = true := by
  induction n generalizing i p with
  | zero => simp [pack]
  | succ n ih =>
    rw [pack,bit_concat _ _ _ _ (hp 0 (by omega))]
    cases i with
    | zero => simp [hb]
    | succ i =>
      rw [ite_eq_right (by omega : ¬64*(i+1)+b < 64), show 64*(i+1)+b-64 = 64*i+b by omega]
      exact (ih (fun i => p (i+1)) (fun i hi => hp (i+1) (by omega)) i).trans
        (by simp)

def geom (m s : ℕ) := ((1 <<< (s*m)) - 1) / ((1 <<< s) - 1)

private theorem geom_succ (m s : ℕ) (hs : 0 < s) :
    geom (m+1) s = 1 + 2^s * geom m s := by
  have hp := Nat.one_lt_two_pow hs.ne'
  have he (t : ℕ) : ∃ q, 2^(s*t) = 1 + (2^s-1)*q := by
    induction t with
    | zero => exact ⟨0, by simp⟩
    | succ t ih =>
      obtain ⟨q,hq⟩ := ih
      refine ⟨1 + 2^s*q,?_⟩
      rw [Nat.mul_succ,pow_add,hq,mul_add (2^s-1),mul_one,← add_assoc,
        Nat.add_sub_cancel' (by omega : 1 ≤ 2^s)]
      ring
  obtain ⟨q,hq⟩ := he m
  have hq' : 2^(s*(m+1)) = 1 + (2^s-1)*(1 + 2^s*q) := by
    rw [Nat.mul_succ,pow_add,hq,mul_add (2^s-1),mul_one,← add_assoc,
      Nat.add_sub_cancel' (by omega : 1 ≤ 2^s)]
    ring
  simp only [geom,Nat.shiftLeft_eq,one_mul,hq',hq,Nat.add_sub_cancel_left,
    Nat.mul_div_cancel_left _ (by omega : 0 < 2^s-1)]

/-- m rows of r lanes each. The first k lanes of every row are selected. -/
def stripes (m r k : ℕ) := geom m (64*r) * ((1 <<< (64*k)) - 1)

theorem bit_stripes (m r k : ℕ) (hr : 0 < r) (hk : k ≤ r)
    (i b : ℕ) (hb : b < 64) :
    (stripes m r k).testBit (64*i+b) = true ↔ i < m*r ∧ i%r < k := by
  induction m generalizing i with
  | zero => simp [stripes,geom]
  | succ m ih =>
    have he : stripes (m+1) r k = 2^(64*k)-1 + 2^(64*r)*stripes m r k := by
      unfold stripes
      rw [geom_succ _ _ (by omega),Nat.shiftLeft_eq,one_mul,add_mul,one_mul,mul_assoc]
    have hp : 2^(64*k)-1 < (2:ℕ)^(64*r) := by
      have := Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : 64*k ≤ 64*r)
      have := Nat.pow_pos (by decide : 0 < 2) (n:=64*k)
      omega
    rw [he,bit_concat _ _ _ _ hp,Nat.succ_mul m r]
    by_cases h : i < r
    · rw [ite_eq_left (by omega : 64*i+b < 64*r),Nat.testBit_two_pow_sub_one,
        decide_eq_true_eq,Nat.mod_eq_of_lt h]
      omega
    · rw [ite_eq_right (by omega : ¬64*i+b < 64*r),show 64*i+b-64*r = 64*(i-r)+b by omega,
        ih,Nat.mod_eq_sub_mod (by omega : i ≥ r)]
      omega


/-- Align the jth group of every row, zeroing all other lanes. -/
def extract (m d k w j : ℕ) := (w >>> (64*(j*k))) &&& stripes m ((d+1)*k) k

/-- Return each aligned group to its own position. -/
def merge (k : ℕ) (a : Lane) : ℕ → ℕ
  | 0 => 0
  | j+1 => merge k a j ||| (a j <<< (64*(j*k)))

private theorem bit_merge (k : ℕ) (a : Lane) (s i b : ℕ) (hb : b < 64) :
    (merge k a s).testBit (64*i+b) = true ↔
      ∃ j < s, j*k ≤ i ∧ (a j).testBit (64*(i-j*k)+b) = true := by
  induction s with
  | zero => simp [merge]
  | succ s ih =>
    rw [merge,Nat.testBit_or,Bool.or_eq_true,ih,Nat.testBit_shiftLeft,Bool.and_eq_true,
      decide_eq_true_eq]
    constructor
    · rintro (⟨j,hj,h⟩|⟨hj,h⟩)
      · exact ⟨j,by omega,h⟩
      · refine ⟨s,by omega,by omega,?_⟩
        rwa [show 64*(i-s*k)+b = 64*i+b-64*(s*k) by omega]
    · rintro ⟨j,hj,hk,h⟩
      by_cases he : j = s
      · subst j
        right
        exact ⟨by omega,by rwa [show 64*i+b-64*(s*k) = 64*(i-s*k)+b by omega]⟩
      · exact Or.inl ⟨j,by omega,hk,h⟩

private theorem group_info {i m d k j : ℕ} (hk : 0 < k) (hi : i < m*((d+1)*k))
    (ha : i % ((d+1)*k) < k) (hj : j ≤ d) :
    i+j*k < m*((d+1)*k) ∧
    (i+j*k)/((d+1)*k) = i/((d+1)*k) ∧
    (i+j*k)%((d+1)*k) = i%((d+1)*k)+j*k := by
  let r := (d+1)*k
  have hr : 0 < r := Nat.mul_pos (by omega) hk
  have hit : i/r < m := (Nat.div_lt_iff_lt_mul hr).mpr hi
  have hlt : i%r+j*k < r := by
    have he : i%r < k := ha
    have hle : (j+1)*k ≤ r := Nat.mul_le_mul_right _ (Nat.succ_le_succ hj)
    rw [Nat.succ_mul j k] at hle
    omega
  have he : i+j*k = i%r+j*k + r*(i/r) := by
    have := Nat.mod_add_div i r
    omega
  have hd : (i+j*k)/r = i/r := by
    rw [he,Nat.add_mul_div_left _ _ hr,Nat.div_eq_of_lt hlt,zero_add]
  refine ⟨(Nat.div_lt_iff_lt_mul hr).mp (by rwa [hd]),hd,?_⟩
  change (i+j*k)%r = i%r+j*k
  rw [he,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hlt]

private theorem extract_bit (m d k w j i b : ℕ) (hk : 0 < k) (hb : b < 64) :
    (extract m d k w j).testBit (64*i+b) = true ↔
      w.testBit (64*(i+j*k)+b) = true ∧ i < m*((d+1)*k) ∧ i%((d+1)*k) < k := by
  have hr : k ≤ (d+1)*k := by rw [Nat.succ_mul d k]; omega
  rw [extract,Nat.testBit_and,Bool.and_eq_true,Nat.testBit_shiftRight,
    bit_stripes _ _ _ (by omega) hr _ _ hb,show 64*(j*k)+(64*i+b) = 64*(i+j*k)+b by ring]

/-- Every original group can be placed back without overlap or gaps. -/
theorem restore (m d k : ℕ) (p : Lane) (hk : 0 < k)
    (hp : ∀ i < m*((d+1)*k), p i < 2^64) :
    merge k (extract m d k (pack (m*((d+1)*k)) p)) (d+1) = pack (m*((d+1)*k)) p := by
  apply Nat.eq_of_testBit_eq
  intro t
  let i := t / 64
  let b := t % 64
  have hb : b < 64 := Nat.mod_lt _ (by decide)
  have ht : t = 64*i+b := (Nat.div_add_mod t 64).symm
  let r := (d+1)*k
  have hr : 0 < r := Nat.mul_pos (by omega) hk
  rw [ht,Bool.eq_iff_iff,bit_merge _ _ _ _ _ hb]
  constructor
  · rintro ⟨j,_,hj,h⟩
    have he := (extract_bit _ _ _ _ _ _ _ hk hb).mp h
    simpa [Nat.sub_add_cancel hj] using he.1
  · intro h
    have hi : i < m*r := ((bit_pack _ _ hp i b hb).mp h).1
    let j := i%r/k
    have hj : j < d+1 := (Nat.div_lt_iff_lt_mul hk).mpr (Nat.mod_lt _ hr)
    have hji : j*k ≤ i := (Nat.div_mul_le_self _ _).trans (Nat.mod_le _ _)
    refine ⟨j,hj,hji,(extract_bit _ _ _ _ _ _ _ hk hb).mpr ?_⟩
    rw [Nat.sub_add_cancel hji]
    refine ⟨h,by change i-j*k < m*r; omega,?_⟩
    have he : i-j*k = i%r%k + r*(i/r) := by
      have h₁ : i%r%k+j*k = i%r := Nat.mod_add_div' _ _
      have h₂ := Nat.mod_add_div i r
      omega
    change (i-j*k)%r < k
    rw [he,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (lt_of_le_of_lt
      (Nat.mod_le _ _) (Nat.mod_lt i hr))]
    exact Nat.mod_lt _ hk


/-- A zeroed unsigned lane is the encoding of the most negative signed
value. Out-of-degree indices are filled with the same harmless value. -/
def aligned (d k : ℕ) (p : ℕ → ℤ) (i j : ℕ) : ℤ :=
  if i%((d+1)*k) < k ∧ j ≤ d then p (i+j*k) else -(2^62)

private theorem enc_bound {x : ℤ} (h : fits x) : encode x < 2^64 := by
  unfold fits at h
  unfold encode
  omega

private theorem aligned_fits {m d k : ℕ} {p : ℕ → ℤ} (hk : 0 < k)
    (hp : ∀ i < m*((d+1)*k), fits (p i)) :
    ∀ i < m*((d+1)*k), ∀ j, fits (aligned d k p i j) := by
  intro i hi j
  unfold aligned
  split
  next h => exact hp _ (group_info hk hi h.1 h.2).1
  next => unfold fits; decide

theorem extract_correct {m d k : ℕ} {p : ℕ → ℤ} (hk : 0 < k)
    (hp : ∀ i < m*((d+1)*k), fits (p i)) {j : ℕ} (hj : j ≤ d) :
    extract m d k (encodeLanes (m*((d+1)*k)) p) j =
      encodeLanes (m*((d+1)*k)) (fun i => aligned d k p i j) := by
  apply Nat.eq_of_testBit_eq
  intro t
  let i := t/64
  let b := t%64
  have hb : b < 64 := Nat.mod_lt t (by decide)
  have ht : t = 64*i+b := (Nat.div_add_mod t 64).symm
  rw [ht,Bool.eq_iff_iff,extract_bit _ _ _ _ _ _ _ hk hb]
  unfold encodeLanes
  rw [bit_pack _ _ (fun i hi => enc_bound (hp i hi)) _ _ hb,
    bit_pack _ _ (fun i hi => enc_bound (aligned_fits hk hp i hi j)) _ _ hb]
  by_cases hi : i < m*((d+1)*k)
  · by_cases ha : i%((d+1)*k) < k
    · simp [aligned,ha,hj,hi,(group_info hk hi ha hj).1]
    · have hz : encode (-(2^62)) = 0 := by decide
      rw [aligned,ite_eq_right (by simp [ha]),hz]
      simp [ha]
  · simp [hi]

private theorem side_eq {α : Type} (f : α → α → α) {a b : ℕ → α} {j d : ℕ} (hj : j ≤ d)
    (h : ∀ i ≤ d, a i = b i) (right : Bool) : side f right d a j = side f right d b j := by
  cases right <;> apply local_eq <;> exact fun i _ hi => h _ (by omega)

private theorem side_fits {a : ℕ → ℤ} {j d : ℕ} (hj : j ≤ d)
    (h : ∀ i ≤ d, fits (a i)) (right : Bool) : fits (side average right d a j) := by
  let v := fun i => if i ≤ d then a i else 0
  have he (i : ℕ) (hi : i ≤ d) : a i = v i := by simp [v,hi]
  have hf (i : ℕ) : fits (v i) := by
    by_cases hi : i ≤ d
    · rw [← he i hi]
      exact h i hi
    · simp [v,hi]; unfold fits; decide
  rw [side_eq average hj he]
  cases right <;> exact triangle_fits _ _ _ hf

theorem bisect_fits {xs ys : List ℕ} {d : ℕ} {p : Controls ℤ}
    (h : Bernstein.all (xs ++ d::ys) (fun js => fits (p js))) (right : Bool) :
    Bernstein.all (xs ++ d::ys) (fun js => fits (bisect average right d xs.length p js)) := by
  induction xs generalizing p with
  | nil =>
    intro j hj
    rw [all_flat]
    intro i hi
    exact side_fits (a:=fun k => p (k::indices ys i)) hj
      (fun k hk => (all_flat _ _).mp (h k hk) i hi) right
  | cons x xs ih =>
    intro j hj
    exact ih (p:=fun js => p (j::js)) (h j hj)

private theorem bisect_index (xs ys : List ℕ) (d : ℕ) (p : Controls ℤ) (right : Bool)
    (a b j : ℕ) :
    bisect average right d xs.length p (indices xs a ++ j :: indices ys b) =
    side average right d (fun t => p (indices xs a ++ t :: indices ys b)) j := by
  induction xs generalizing p a with
  | nil => rfl
  | cons x xs ih => exact ih (fun js => p (a / width xs :: js)) (a % width xs)

private theorem shifted_index {xs ys : List ℕ} {d i j : ℕ}
    (hi : i < width xs * ((d+1)*width ys)) (ha : i%((d+1)*width ys) < width ys)
    (hj : j ≤ d) :
    indices (xs ++ d::ys) (i+j*width ys) =
    indices xs (i/((d+1)*width ys)) ++ j :: indices ys (i%((d+1)*width ys)) := by
  have g := group_info (width_pos ys) hi ha hj
  rw [indices_append _ _ _ (by rw [width_append,width]; exact g.1),
    width,g.2.1,g.2.2,indices.eq_2,Nat.add_mul_div_right _ _ (width_pos ys),
    Nat.div_eq_of_lt ha,zero_add,Nat.add_mul_mod_self_right,Nat.mod_eq_of_lt ha]


private theorem side_const (right : Bool) (d j : ℕ) (c : ℤ) :
    side average right d (fun _ => c) j = c := by
  have h (t b : ℕ) : triangle average t (fun _ => c) b = c := by
    induction t generalizing b with
    | zero => rfl
    | succ t ih => rw [successor,ih,ih]; unfold average; omega
  cases right <;> exact h _ _

private theorem aligned_side {xs ys : List ℕ} {d i j : ℕ}
    (p : Controls ℤ) (right : Bool)
    (hi : i < width xs * ((d+1)*width ys)) (hj : j ≤ d) :
    side average right d
      (aligned d (width ys) (fun a => p (indices (xs ++ d::ys) a)) i) j =
    aligned d (width ys)
      (fun a => bisect average right d xs.length p (indices (xs ++ d::ys) a)) i j := by
  by_cases ha : i%((d+1)*width ys) < width ys
  · conv => rhs; rw [aligned,ite_eq_left ⟨ha,hj⟩,shifted_index hi ha hj,bisect_index]
    apply side_eq average hj
    intro t ht
    rw [aligned,ite_eq_left ⟨ha,ht⟩,shifted_index hi ha ht]
  · unfold aligned
    simp only [ha,false_and,ite_eq_right,not_false_eq_true]
    exact side_const _ _ _ _

private theorem enc_congr {n : ℕ} {f g : ℕ → ℤ} (h : ∀ i < n, f i = g i) :
    encodeLanes n f = encodeLanes n g := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih =>
    have he := ih (f:=fun i => f (i+1)) (g:=fun i => g (i+1))
      (fun i hi => h (i+1) (by omega))
    unfold encodeLanes at he ⊢
    rw [pack,pack,h 0 (by omega),he]

/-- Packed word operation for a given parameter axis. m is the number
of blocks, k the number of lanes per group, d the degree of that axis. -/
def split (m d k : ℕ) (right : Bool) (w : ℕ) : ℕ :=
  merge k (side (midpoint (m*((d+1)*k))) right d (extract m d k w)) (d+1)

theorem split_correct {xs ys : List ℕ} {d : ℕ} {p : Controls ℤ}
    (hp : Bernstein.all (xs ++ d::ys) (fun js => fits (p js))) (right : Bool) :
    split (width xs) d (width ys) right (packTensor (xs ++ d::ys) p) =
      packTensor (xs ++ d::ys) (bisect average right d xs.length p) := by
  have hq := bisect_fits hp right
  rw [all_flat,width_append,width] at hp hq
  let m := width xs
  let k := width ys
  let n := m*((d+1)*k)
  let f := fun a => p (indices (xs ++ d::ys) a)
  let g := fun a => bisect average right d xs.length p (indices (xs ++ d::ys) a)
  have hk : 0 < k := width_pos ys
  have he (j : ℕ) (hj : j ≤ d) :
      side (midpoint n) right d (extract m d k (encodeLanes n f)) j =
      extract m d k (encodeLanes n g) j := by
    have hs : ∀ a ≤ d, extract m d k (encodeLanes n f) a =
        encodeLanes n (fun i => aligned d k f i a) := fun _ ha => extract_correct hk hp ha
    rw [side_eq (midpoint n) hj hs,ends n d (aligned d k f) j right (aligned_fits hk hp),
      extract_correct hk hq hj]
    exact enc_congr (fun i hi => aligned_side p right hi hj)
  have hm (t : ℕ) (ht : t ≤ d+1) :
      merge k (side (midpoint n) right d (extract m d k (encodeLanes n f))) t =
      merge k (extract m d k (encodeLanes n g)) t := by
    induction t with
    | zero => rfl
    | succ t ih => rw [merge,merge,ih (by omega),he t (by omega)]
  unfold packTensor
  rw [width_append,width]
  change split m d k right (encodeLanes n f) = encodeLanes n g
  rw [split,hm _ le_rfl]
  exact restore m d k _ hk (fun i hi => enc_bound (hq i hi))

/-- Act on the whole collection of coefficient rows. -/
def splitWords (xs ys : List ℕ) (d : ℕ) (right : Bool) (w : Lane) : Lane :=
  fun j => split (width xs) d (width ys) right (w j)

theorem splitWords_correct {xs ys : List ℕ} {d : ℕ} {p : Controls ℤ}
    (hp : valid (xs ++ d::ys) p) (right : Bool) :
    splitWords xs ys d right (words (xs ++ d::ys) p) =
    words (xs ++ d::ys) (bisect average right d (xs.length+1) p) := by
  funext j
  exact split_correct (p:=fun js => p (j::js)) (hp j) right

theorem valid_split {xs ys : List ℕ} {d : ℕ} {p : Controls ℤ}
    (hp : valid (xs ++ d::ys) p) (right : Bool) :
    valid (xs ++ d::ys) (bisect average right d (xs.length+1) p) :=
  fun j => bisect_fits (p:=fun js => p (j::js)) (hp j) right

#print axioms FivePairs.Packed.Axis.splitWords_correct
#print axioms FivePairs.Packed.Axis.valid_split


/-- A complete binary parameter subdivision for a fixed pair of tables.
All leaves must pass the univariate test. The index enforces a valid
axis at each fork. This type has no constructor for an unchecked leaf. -/
inductive Tree : List ℕ → Type where
  | leaf (ds : List ℕ) : Tree ds
  | fork (xs ys : List ℕ) (d : ℕ)
      (l r : Tree (xs ++ d::ys)) : Tree (xs ++ d::ys)

def visit (depth : ℕ) : {ds : List ℕ} → Tree ds → ℕ → Lane → Lane → Bool
  | _, .leaf ds, e, p, q => verify depth (width ds) e p q
  | _, .fork xs ys d l r, e, p, q =>
      visit depth l (e+d) (splitWords xs ys d false p) (splitWords xs ys d false q) &&
      visit depth r (e+d) (splitWords xs ys d true p) (splitWords xs ys d true q)

theorem visit_sound (depth : ℕ) {ds : List ℕ} (tree : Tree ds) {e : ℕ} {p q : Controls ℤ}
    (hp : valid ds p) (hq : valid ds q)
    (h : visit depth tree e (words ds p) (words ds q) = true) :
    Pass (5::ds) (4::ds) (e:ℝ) p q := by
  induction tree generalizing e p q with
  | leaf ds =>
    rw [visit] at h
    exact verify_sound depth ds hp hq h
  | fork xs ys d l r ihl ihr =>
    rw [visit,Bool.and_eq_true,splitWords_correct hp,splitWords_correct hq,
      splitWords_correct hp,splitWords_correct hq] at h
    refine Pass.split (ds:=5::xs) (es:=4::xs) (ds':=ys) (es':=ys)
      (d:=d) (g:=d) rfl ?_
    intro right
    cases right
    · simpa using ihl (valid_split hp false) (valid_split hq false) h.1
    · simpa using ihr (valid_split hp true) (valid_split hq true) h.2

theorem checked_of_visit (depth : ℕ) {ds : List ℕ} (tree : Tree ds) (x : Params)
    (L a b c d e s : ℝ) (table : ℕ → Controls ℝ) (p q : Controls ℤ) (err : ℕ)
    (htable : ∀ j ≤ 5, tensor ds (table j) x = signed L a b c d e s j)
    (hvp : valid ds p) (hvq : valid ds q)
    (hp : close (5::ds) err (rows table 0) p)
    (hq : close (4::ds) err (rows table 1) q)
    (h : visit depth tree err (words ds p) (words ds q) = true) :
    Checked ds x L a b c d e s :=
  ⟨table,p,q,err,htable,hp,hq,visit_sound depth tree hvp hvq h⟩

#print axioms FivePairs.Packed.Axis.checked_of_visit

end Axis
end FivePairs.Packed
