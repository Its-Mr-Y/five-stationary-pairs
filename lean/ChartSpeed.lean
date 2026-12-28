module

public import ChartTraversal

/-!
# Whole-row subdivision for ordinary chart checks

A word has 7,260 guarded lanes, with consecutive groups of `k` lanes for
one axis. A shift by `64*k` aligns every adjacent pair simultaneously.
This costs `d` full-word midpoints per degree-`d` triangle instead of
`d*(d+1)/2`, and both edges can use the same levels. `extract_level` proves
that columns affected by incorrectly paired block boundaries are never read.

`visit_eq` connects these operations to the original traversal on enclosed
inputs, with the same exact-midpoint checks and error budgets. The root
contract remains `ChartTraversal.rootRows`. For large trees use `Done.join`
and `Done.restart` rather than reducing the entire `run` at once.
-/

@[expose] public section
namespace FivePairs.ChartSpeed
open Bernstein Packed ChartTraversal Cover Domain

/-- All columns of a triangle row in their original places. The final `t`
groups of each block are scratch: those columns never reach an output. -/
def level (n k w : ℕ) : ℕ → ℕ
  | 0 => w
  | t+1 => let v := level n k w t; midpoint n v (v >>> (64*k))

/-- OR together a sequence of disjoint group projections. -/
def combine (p : Lane) : ℕ → ℕ
  | 0 => 0
  | j+1 => Nat.lor (combine p j) (p j)

/-- Select only one group per level. The right edge is already in the
correct place: shift the common mask rather than the varying data. -/
def split (m d k : ℕ) (right : Bool) (w : ℕ) : ℕ :=
  let a := level (m*((d+1)*k)) k w
  let mask := Axis.stripes m ((d+1)*k) k
  if right then
    combine (fun j => Nat.land (a (d-j)) (Nat.shiftLeft mask (64*(j*k)))) (d+1)
  else
    combine (fun j => Nat.shiftLeft (Nat.land (a j) mask) (64*(j*k))) (d+1)

/-- A packed tensor word with guard bits clear. The witness is extended
arbitrarily, but within range, beyond the last lane. -/
def Valid (n w : ℕ) : Prop :=
  ∃ p : ℕ → ℤ, (∀ i, fits (p i)) ∧ w = encodeLanes n p

private theorem pack_congr {n : ℕ} {p q : Lane} (h : ∀ i < n, p i = q i) :
    Packed.pack n p = Packed.pack n q := by
  induction n generalizing p q with
  | zero => rfl
  | succ n ih =>
    rw [Packed.pack,Packed.pack,h 0 (by omega),
      ih (p:=fun i => p (i+1)) (q:=fun i => q (i+1)) (fun i hi => h _ (by omega))]

theorem valid_of_lanes {n : ℕ} {p : ℕ → ℤ} (h : ∀ i < n, fits (p i)) :
    Valid n (encodeLanes n p) := by
  refine ⟨fun i => if i < n then p i else 0,?_,?_⟩
  · intro i
    dsimp only
    split
    · exact h _ (by assumption)
    · unfold fits; decide
  · apply pack_congr
    intro i hi
    simp only [hi,ite_true]

private theorem pad (n : ℕ) (p q : Lane) (ha : ∀ i < n, p i = q i) (hz : q n = 0) :
    Packed.pack n p = Packed.pack (n+1) q := by
  induction n generalizing p q with
  | zero => simp [Packed.pack,hz]
  | succ n ih =>
    rw [Packed.pack,Packed.pack,ha 0 (by omega),
      ih (fun i => p (i+1)) (fun i => q (i+1)) (fun i hi => ha _ (by omega)) hz]

private theorem Valid.shiftOne {n w : ℕ} (h : Valid n w) : Valid n (w >>> 64) := by
  cases n with
  | zero =>
    obtain ⟨p,hp,rfl⟩ := h
    exact ⟨p,hp,by simp [encodeLanes,Packed.pack]⟩
  | succ n =>
    obtain ⟨p,hp,rfl⟩ := h
    refine ⟨fun i => if i < n then p (i+1) else -(2^62),?_,?_⟩
    · intro i
      dsimp only
      split
      · exact hp _
      · unfold fits; decide
    · have hb : encode (p 0) < 2^64 := by
        have := hp 0
        unfold fits at this
        unfold encode
        omega
      unfold encodeLanes
      conv => lhs; rw [Packed.pack,Nat.shiftRight_eq_div_pow,Nat.add_mul_div_left _ _ (by decide),
        Nat.div_eq_of_lt hb,zero_add]
      apply pad
      · intro i hi
        simp only [hi,ite_true]
      · simp only [lt_self_iff_false,ite_false]
        decide

theorem Valid.shift {n w : ℕ} (h : Valid n w) (k : ℕ) : Valid n (w >>> (64*k)) := by
  induction k with
  | zero => simpa using h
  | succ k ih => rw [Nat.mul_succ,Nat.shiftRight_add]; exact ih.shiftOne

theorem Valid.midpoint {n a b : ℕ} (ha : Valid n a) (hb : Valid n b) :
    Valid n (Packed.midpoint n a b) := by
  obtain ⟨p,hp,rfl⟩ := ha
  obtain ⟨q,hq,rfl⟩ := hb
  rw [midpoint_correct _ _ _ (fun i _ => hp i) (fun i _ => hq i)]
  refine ⟨_,?_,rfl⟩
  intro i
  have h₁ := hp i
  have h₂ := hq i
  unfold fits at h₁ h₂ ⊢
  unfold average
  omega

theorem Valid.level {n w : ℕ} (h : Valid n w) (k t : ℕ) :
    Valid n (ChartSpeed.level n k w t) := by
  induction t with
  | zero => exact h
  | succ t ih => exact ih.midpoint (ih.shift k)

private theorem aligned_fits (d k : ℕ) (p : ℕ → ℤ) (hp : ∀ i, fits (p i)) (i j : ℕ) :
    fits (Axis.aligned d k p i j) := by
  unfold Axis.aligned
  split
  · exact hp _
  · unfold fits; decide

/-- Midpoint commutes with the periodic projection, including its zero fill. -/
theorem extract_midpoint {m d k a b j : ℕ} (hk : 0 < k) (hj : j ≤ d)
    (ha : Valid (m*((d+1)*k)) a) (hb : Valid (m*((d+1)*k)) b) :
    Axis.extract m d k (midpoint (m*((d+1)*k)) a b) j =
    midpoint (m*((d+1)*k)) (Axis.extract m d k a j) (Axis.extract m d k b j) := by
  obtain ⟨p,hp,rfl⟩ := ha
  obtain ⟨q,hq,rfl⟩ := hb
  have hf (i : ℕ) : fits (average (p i) (q i)) := by
    have h₁ := hp i
    have h₂ := hq i
    unfold fits at h₁ h₂ ⊢
    unfold average
    omega
  rw [midpoint_correct _ _ _ (fun i _ => hp i) (fun i _ => hq i),
    Axis.extract_correct hk (fun i _ => hf i) hj,
    Axis.extract_correct hk (fun i _ => hp i) hj,
    Axis.extract_correct hk (fun i _ => hq i) hj,
    midpoint_correct _ _ _ (fun i _ => aligned_fits d k p hp i j)
      (fun i _ => aligned_fits d k q hq i j)]
  congr 1
  funext i
  unfold Axis.aligned
  split
  · rfl
  · unfold average; omega

private theorem extract_shift (m d k w j : ℕ) :
    Axis.extract m d k (w >>> (64*k)) j = Axis.extract m d k w (j+1) := by
  unfold Axis.extract
  rw [← Nat.shiftRight_add,Nat.succ_mul j k,Nat.mul_add 64,Nat.add_comm]

/-- A shifted word can mix adjacent blocks only in the discarded columns. -/
theorem extract_level {m d k w : ℕ} (hk : 0 < k) (hw : Valid (m*((d+1)*k)) w)
    (t j : ℕ) (hj : j+t ≤ d) :
    Axis.extract m d k (level (m*((d+1)*k)) k w t) j =
      triangle (midpoint (m*((d+1)*k))) t (Axis.extract m d k w) j := by
  induction t generalizing j with
  | zero => rfl
  | succ t ih =>
    rw [level,extract_midpoint hk (by omega : j ≤ d) (hw.level k t) ((hw.level k t).shift k),
      extract_shift,successor,ih j (by omega),ih (j+1) (by omega)]

private theorem aligned_mask (w a s : ℕ) :
    w &&& (a <<< s) = ((w >>> s) &&& a) <<< s := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : s ≤ i
  · simp [Nat.testBit_shiftLeft,Nat.testBit_shiftRight,hi,Nat.add_sub_of_le hi]
  · simp [Nat.testBit_shiftLeft,hi]

private theorem merge_congr {k n : ℕ} {p q : Lane}
    (h : ∀ i < n, p i = q i <<< (64*(i*k))) :
    combine p n = Axis.merge k q n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [combine,Axis.merge,h n (by omega),ih (fun i hi => h _ (by omega))]
    rfl

/-- Equivalence for any positive stride, not just the four ordinary axes. -/
theorem split_eq {m d k w : ℕ} (hk : 0 < k) (hw : Valid (m*((d+1)*k)) w) (r : Bool) :
    split m d k r w = Axis.split m d k r w := by
  cases r
  · apply merge_congr
    intro j hj
    have he := extract_level hk hw j 0 (by omega)
    simp only [Axis.extract,Nat.zero_mul,Nat.mul_zero,Nat.shiftRight_zero] at he
    exact congrArg (fun x : ℕ => x <<< (64*(j*k))) he
  · apply merge_congr
    intro j hj
    exact (aligned_mask _ _ _).trans (congrArg (fun x : ℕ => x <<< (64*(j*k)))
      (extract_level hk hw (d-j) j (by omega)))

/-! ## Specialization to the ordinary tensor and its six shared rows -/

def axis (i : ℕ) (r : Bool) (w : Lane) : Lane :=
  fun j => match i with
  | 0 => split 1 9 726 r (w j)
  | 1 => split 10 5 121 r (w j)
  | 2 => split 60 10 11 r (w j)
  | _ => split 660 10 1 r (w j)

def degree : ℕ → ℕ
  | 0 => 9
  | 1 => 5
  | _ => 10

/-- Canonical literal arguments at each small de Casteljau row. -/
def pin (w : Lane) : Lane
  | 0 => w 0
  | 1 => w 1
  | 2 => w 2
  | 3 => w 3
  | 4 => w 4
  | 5 => w 5
  | j+6 => w (j+6)

theorem pin_eq (w : Lane) : pin w = w := by
  funext j
  rcases j with _|_|_|_|_|_|j <;> rfl

def line (m : ℕ → ℕ → ℕ) : ℕ → Lane → Lane
  | 0,p => p
  | t+1,p => line m t (pin (row m p))

theorem line_eq (m : ℕ → ℕ → ℕ) (d : ℕ) (p : Lane) : line m d p = triangle m d p := by
  induction d generalizing p with
  | zero => rfl
  | succ d ih => rw [line,pin_eq,ih,triangle]

def edge (r : Bool) (d : ℕ) (p : Lane) : Lane :=
  pin fun j => if r then line (midpoint 7260) (d-j) p j else line (midpoint 7260) j p 0

theorem edge_eq (r : Bool) (d : ℕ) (p : Lane) : edge r d p = side (midpoint 7260) r d p := by
  simp only [edge,pin_eq,line_eq]
  rfl

def univariate : ℕ → ℕ → Lane → Lane → Bool
  | depth,e,p,q =>
      test true 7260 4 e q || test true 7260 5 e p || test false 7260 5 e p ||
        match depth with
        | 0 => false
        | k+1 =>
          univariate k (e+5) (edge false 5 p) (edge false 4 q) &&
          univariate k (e+5) (edge true 5 p) (edge true 4 q)

theorem univariate_eq (depth e : ℕ) (p q : Lane) :
    univariate depth e p q = Packed.verify depth 7260 e p q := by
  induction depth generalizing e p q with
  | zero => rfl
  | succ d ih => simp only [univariate,edge_eq,ih,Packed.verify]

/-- A second cut point for a leaf with a large univariate tree. -/
theorem univariate_join {depth e : ℕ} {p q : Lane}
    (l : univariate depth (e+5) (edge false 5 p) (edge false 4 q) = true)
    (r : univariate depth (e+5) (edge true 5 p) (edge true 4 q) = true) :
    univariate (depth+1) e p q = true := by
  simp only [univariate,l,r,Bool.and_self,Bool.or_true]

/-- Use exactly the clamping convention of `fromWords`, but refer to each
of the six inputs via a canonical literal across both sign tests. -/
def load (w : Lane) := pin fun j => w (min j 5)

def verify (depth e : ℕ) (w : Lane) : Bool :=
  univariate depth e (load w) (fun j => load w (j+1))

theorem verify_eq (depth e : ℕ) (w : Lane) :
    verify depth e w = (fromWords e w).verify depth := by
  rw [verify,univariate_eq,load,pin_eq,Input.verify,Input.save_eq,Cache.verify_eq]
  rfl

/-- Retain just six packed words until a univariate verification starts. -/
def visit (depth k : ℕ) (b : Box) (e : ℕ) (w : Lane) : Plan → Bool
  | .ordinary j => if j = k then verify depth e w else true
  | .corner | .collar => true
  | .split i l h =>
    if uses k l || uses k h then
      decide (2 * Cover.mid (b i) = (b i).lo + (b i).hi) &&
      visit depth k (left b i) (e+degree i) (axis i false w) l &&
      visit depth k (right b i) (e+degree i) (axis i true w) h
    else true

private theorem step_eq {xs ys : List ℕ} {d e : ℕ} {w : Lane} (r : Bool)
    (hw : ∀ j ≤ 5, Valid (width xs * ((d+1) * width ys)) (w j)) :
    fromWords (e+d) (fun j => split (width xs) d (width ys) r (w j)) =
    (fromWords e w).step xs ys d r := by
  simp only [Input.step,Cache.splitWords_eq,fromWords]
  refine congrArg₂ (Input.mk (e+d)) ?_ ?_
  · exact funext (fun j => split_eq (width_pos ys) (hw _ (min_le_right j 5)) r)
  · exact funext (fun j => split_eq (width_pos ys) (hw _ (min_le_right (j+1) 5)) r)

private theorem valid_words {ds : List ℕ} {p : Controls ℤ} (hp : Packed.valid ds p) (j : ℕ) :
    Valid (width ds) (words ds p j) :=
  valid_of_lanes (p:=fun i => p (j::indices ds i)) ((all_flat ds _).mp (hp j))

theorem axis_eq {σ s : ℝ} {k e : ℕ} {b : Box} {w : Lane}
    (h : Encloses dims σ k s b (fromWords e w)) (i : ℕ) (r : Bool) :
    fromWords (e+degree i) (axis i r w) = (fromWords e w).split i r := by
  obtain ⟨_,_,p,_,_,_,_,_,hp,_,he,_⟩ := h
  have hw (j : ℕ) (hj : j ≤ 5) : Valid 7260 (w j) := by
    have hh := congrFun he j
    simp only [fromWords,min_eq_left hj] at hh
    rw [hh]
    exact valid_words hp j
  rcases i with _|_|_|i
  · exact step_eq (xs:=[]) (ys:=[5,10,10]) (d:=9) r hw
  · exact step_eq (xs:=[9]) (ys:=[10,10]) (d:=5) r hw
  · exact step_eq (xs:=[9,5]) (ys:=[10]) (d:=10) r hw
  · exact step_eq (xs:=[9,5,10]) (ys:=[]) (d:=10) r hw

/-- Only checked trees and enclosed inputs are needed. No precondition on
how the six words were produced, except the original root interface. -/
theorem visit_eq {σ s : ℝ} {depth k e : ℕ} {b : Box} {w : Lane} {t : Plan}
    (plan : t.check false b = true) (h : Encloses dims σ k s b (fromWords e w)) :
    visit depth k b e w t = ChartTraversal.visit depth k b (fromWords e w) t := by
  induction t generalizing b e w with
  | ordinary j => rw [visit,ChartTraversal.visit,verify_eq]
  | corner | collar => rfl
  | split i l u il iu =>
    simp only [Plan.check,Bool.and_eq_true,decide_eq_true_eq] at plan
    rw [visit,ChartTraversal.visit,Input.save_eq]
    by_cases hm : 2 * Cover.mid (b i) = (b i).lo + (b i).hi
    · have hc (r : Bool) : Encloses dims σ k s (child b i r)
          (fromWords (e+degree i) (axis i r w)) := by
        rw [axis_eq h]
        exact h.split plan.1.1 hm r
      rw [il plan.1.2 (hc false),iu plan.2 (hc true),axis_eq h,axis_eq h]
    · simp [hm]

/-- Same sign and slope indexing as `ChartTraversal.Bank`, but each entry
stores just the error and the six rows from `rootRows`. -/
abbrev Roots := ℕ → Bool → ℕ × Lane

def bank (a : Roots) : Bank := fun k pos => fromWords (a k pos).1 (a k pos).2

/-! ## Independent kernel checks

A `Job` can be checked directly, split at an actual plan fork, or restarted
with six proposed packed literals. `Done.restart` checks *all* of them. It
cannot change the plan, box, error, slope or depth. This allows kernel caches
to be released between small subtrees without trusting any preprocessing. -/
structure Job where
  b : Box
  e : ℕ
  w : Lane
  t : Plan

def Job.root (a : Roots) (k : ℕ) (pos : Bool) (t : Plan) : Job :=
  ⟨unitBox,(a k pos).1,(a k pos).2,t⟩

def Job.fork (x : Job) : Bool :=
  match x.t with
  | .split i _ _ => decide (2 * Cover.mid (x.b i) = (x.b i).lo + (x.b i).hi)
  | _ => false

def Job.child (x : Job) (r : Bool) : Job :=
  match x.t with
  | .split i l h =>
    ⟨ChartTraversal.child x.b i r, x.e + degree i, axis i r x.w, if r then h else l⟩
  | _ => x

/-- A path never redirects a job at a leaf. Proof assembly uses `Done.join`,
which independently requires an actual fork at each join. -/
def Job.follow (x : Job) (path : List Bool) := path.foldl Job.child x

/-- A shallow wrapper keeps conversion of job indices separate from the
reduction of their expensive Boolean checks. -/
structure Done (depth k : ℕ) (x : Job) : Prop where
  proof : visit depth k x.b x.e x.w x.t = true

/-- At an ordinary leaf, the remaining obligation may itself be split
with `univariate_join` after unfolding `verify`. -/
theorem Done.of_leaf {depth k : ℕ} {x : Job} (h : x.t = .ordinary k)
    (ok : verify depth x.e x.w = true) : Done depth k x := by
  constructor
  rw [h,visit,ite_eq_left rfl]
  exact ok

theorem Done.join {depth k : ℕ} {x : Job} (fork : x.fork = true)
    (l : Done depth k (x.child false)) (h : Done depth k (x.child true)) :
    Done depth k x := by
  rcases x with ⟨b,e,w,t⟩
  cases t with
  | ordinary | corner | collar => simp [Job.fork] at fork
  | split i lo hi =>
    constructor
    rw [visit]
    split
    · rw [Bool.and_eq_true,Bool.and_eq_true]
      exact ⟨⟨fork,l.proof⟩,h.proof⟩
    · rfl

/-- Convenience form for generating proofs from root-relative path lists. -/
theorem Done.joinAt {depth k : ℕ} {x : Job} {path : List Bool}
    (fork : (x.follow path).fork = true)
    (l : Done depth k (x.follow (path ++ [false])))
    (h : Done depth k (x.follow (path ++ [true]))) : Done depth k (x.follow path) := by
  apply Done.join fork <;> simp only [Job.follow,List.foldl_append,List.foldl_cons,
    List.foldl_nil] at l h ⊢
  · exact l
  · exact h

def sameRows (p q : Lane) : Bool := (List.range 6).all fun j => p j == q j

/-- Six separate small equality proofs can replace a single checkpoint
reduction. Each proof then needs space for only one row of ancestors. -/
theorem sameRows_of_eq {p q : Lane}
    (h0 : p 0 = q 0) (h1 : p 1 = q 1) (h2 : p 2 = q 2)
    (h3 : p 3 = q 3) (h4 : p 4 = q 4) (h5 : p 5 = q 5) : sameRows p q = true := by
  simp only [sameRows,List.all_eq_true,List.mem_range,beq_iff_eq]
  intro j hj
  rcases j with _|_|_|_|_|_|j <;> first | assumption | omega

private theorem visit_congr {p q : Lane} (hp : ∀ j ≤ 5, p j = q j)
    (depth k : ℕ) (b : Box) (e : ℕ) (t : Plan) :
    visit depth k b e p t = visit depth k b e q t := by
  induction t generalizing p q b e with
  | ordinary j =>
    have hw : fromWords e p = fromWords e q := by
      refine congrArg₂ (Input.mk e) ?_ ?_
      · exact funext (fun i => hp _ (min_le_right i 5))
      · exact funext (fun i => hp _ (min_le_right (i+1) 5))
    rw [visit,visit,verify_eq,verify_eq,hw]
  | corner | collar => rfl
  | split i l h il ih =>
    have he (r : Bool) (j : ℕ) (hj : j ≤ 5) : axis i r p j = axis i r q j := by
      simp only [axis,hp j hj]
    rw [visit,visit,il (he false),ih (he true)]

theorem Done.restart {depth k : ℕ} {x : Job} {q : Lane}
    (same : sameRows x.w q = true) (rest : Done depth k {x with w := q}) : Done depth k x := by
  simp only [sameRows,List.all_eq_true,List.mem_range,beq_iff_eq] at same
  constructor
  rw [visit_congr (p:=x.w) (q:=q) (fun j hj => same j (by omega))]
  exact rest.proof

/-- Combine jobs for the two signs at each slope, using only the calls
for slopes actually needed by the plan. -/
theorem of_jobs {depth : ℕ} {a : Roots} {σ : ℝ} {t : Plan}
    (plan : t.check false unitBox = true) (ha : Ready σ (bank a))
    (jobs : ∀ k < 11, uses k t = true → ∀ pos, Done depth k (Job.root a k pos t)) :
    t.AtLeaves (Test (regular σ) false) unitBox := by
  apply atLeaves (depth:=depth) plan
  intro k hk hu pos
  refine ⟨bank a k pos,ha k hk pos,?_⟩
  unfold bank
  rw [← visit_eq plan (ha k hk pos)]
  exact (jobs k hk hu pos).proof

theorem normalChecks_of_jobs {depth : ℕ} {plus minus : Roots}
    (hp : Ready 1 (bank plus)) (hm : Ready (-1) (bank minus))
    (p : ∀ k < 11, uses k ordinary0 = true → ∀ pos, Done depth k (Job.root plus k pos ordinary0))
    (m : ∀ k < 11, uses k ordinary1 = true → ∀ pos, Done depth k (Job.root minus k pos ordinary1)) :
    NormalChecks :=
  ⟨of_jobs check_ordinary0 hp p,of_jobs check_ordinary1 hm m⟩

/-! ## Single-call interface -/

def run (depth : ℕ) (a : Roots) (t : Plan) : Bool :=
  (List.range 11).all fun k =>
    visit depth k unitBox (a k true).1 (a k true).2 t &&
    visit depth k unitBox (a k false).1 (a k false).2 t

theorem run_sound {depth : ℕ} {a : Roots} {σ : ℝ} {t : Plan}
    (plan : t.check false unitBox = true) (ha : Ready σ (bank a)) (ok : run depth a t = true) :
    t.AtLeaves (Test (regular σ) false) unitBox := by
  apply of_jobs (depth:=depth) plan ha
  simp only [run,List.all_eq_true,List.mem_range,Bool.and_eq_true] at ok
  intro k hk _ pos
  constructor
  cases pos
  · exact (ok k hk).2
  · exact (ok k hk).1

theorem normalChecks {depth : ℕ} {plus minus : Roots}
    (hp : Ready 1 (bank plus)) (hm : Ready (-1) (bank minus))
    (okp : run depth plus ordinary0 = true) (okm : run depth minus ordinary1 = true) :
    NormalChecks :=
  ⟨run_sound check_ordinary0 hp okp,run_sound check_ordinary1 hm okm⟩

#print axioms FivePairs.ChartSpeed.split_eq
#print axioms FivePairs.ChartSpeed.visit_eq
#print axioms FivePairs.ChartSpeed.Done.joinAt
#print axioms FivePairs.ChartSpeed.Done.restart
#print axioms FivePairs.ChartSpeed.normalChecks_of_jobs
#print axioms FivePairs.ChartSpeed.normalChecks
end FivePairs.ChartSpeed
