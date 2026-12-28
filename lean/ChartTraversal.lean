module

public import PackedAxis
public import Checker

/-!
# Ordinary chart traversal with mixed slopes

One traversal handles one slope and one sign of the compact chart. Only
leaves requesting that slope consult the univariate verifier. At a parameter
split the integer midpoint must be exact: `Cover.mid` alone rounds down,
whereas the tensor subdivision always uses a real half interval.
-/

@[expose] public section
namespace FivePairs.ChartTraversal
open Bernstein Cover Domain

abbrev dims : List ℕ := [9,5,10,10]

/-- Local coordinates `x` of the global point `p` in `b`. The affine form
also works when an interval has zero width. -/
def Maps (b : Box) (p : Point) (x : Params) : Prop :=
  ∀ j, (scale : ℝ) * p j = (b j).lo + ((b j).hi - ((b j).lo : ℝ)) * x j

theorem coordinates {b : Box} {p : Point} (hp : Inside b p) :
    ∃ x : Params, (∀ j, x j ∈ Set.Icc (0:ℝ) 1) ∧ Maps b p x := by
  let x : Params := fun j => ((scale : ℝ) * p j - (b j).lo) / ((b j).hi - ((b j).lo : ℝ))
  refine ⟨x,?_,?_⟩
  · intro j
    have h := hp j
    have hn := sub_nonneg.mpr h.1
    have hd := sub_nonneg.mpr (h.1.trans h.2)
    exact ⟨div_nonneg hn hd, div_le_one_of_le₀ (sub_le_sub h.2 le_rfl) hd⟩
  · intro j
    have h := hp j
    dsimp only [x]
    rcases (h.1.trans h.2).eq_or_lt with e | e
    · rw [e, sub_self, zero_mul, add_zero]
      exact h.2.antisymm (e ▸ h.1)
    · rw [mul_div_cancel₀ _ (sub_pos.mpr e).ne']
      ring

theorem Maps.unit {p : Point} {x : Params} (h : Maps unitBox p x) : x = p := by
  funext j
  have e := h j
  norm_num [unitBox,scale] at e
  linarith

def child (b : Box) (i : ℕ) (r : Bool) := if r then right b i else left b i

theorem Maps.parent {b : Box} {p : Point} {x : Params} {i : ℕ} {r : Bool}
    (h : Maps (child b i r) p x) (exactMid : 2 * mid (b i) = (b i).lo + (b i).hi) :
    Maps b p (rescale r i x) := by
  intro j
  by_cases e : j = i
  · subst j
    have hm : 2 * (mid (b i) : ℝ) = (b i).lo + ((b i).hi : ℝ) := by exact_mod_cast exactMid
    have he : (mid (b i) : ℝ) = ((b i).lo + ((b i).hi : ℝ)) / 2 := by linarith
    rw [h i]
    cases r <;> simp [child,left,right,rescale,half,he] <;> ring
  · cases r <;> simpa [child,left,right,rescale,e] using h j

/-! The specification `Bernstein.side` can evaluate the same input repeatedly,
including at previous subdivisions. Cache the entries of each row, retaining
the old function outside the range so that the equalities hold everywhere. -/
namespace Cache
open Packed

@[noinline] def save (n : ℕ) (p : Lane) : Lane :=
  let a := (List.range n).map p
  fun i => if h : i < a.length then a[i] else p i

theorem save_eq (n : ℕ) (p : Lane) : save n p = p := by
  funext i
  unfold save
  split <;> simp

/-- Compute one boundary of the de Casteljau triangle, row by row. -/
def edge (m : ℕ → ℕ → ℕ) (r : Bool) : ℕ → Lane → Lane
  | 0, p => side m r 0 p
  | d+1, p =>
      let next := edge m r d (save (d+1) (row m p))
      if r then fun j => if j ≤ d then next j else p j
      else fun j => match j with | 0 => p 0 | i+1 => next i

theorem edge_eq (m : ℕ → ℕ → ℕ) (r : Bool) (d : ℕ) (p : Lane) :
    edge m r d p = side m r d p := by
  induction d generalizing p with
  | zero => rfl
  | succ d ih =>
    rw [edge,save_eq,ih]
    funext j
    cases r
    · cases j <;> rfl
    · by_cases h : j ≤ d
      · simp only [h,ite_true,side,show d+1-j = d-j+1 by omega,triangle]
      · simp only [ite_true,ite_eq_right h,side,show d+1-j = 0 by omega,triangle]

/-- Extract each aligned group once before forming the triangle. -/
def splitWords (xs ys : List ℕ) (d : ℕ) (r : Bool) (w : Lane) : Lane :=
  let m := width xs
  let k := width ys
  fun j =>
    let groups := save (d+1) (Axis.extract m d k (w j))
    Axis.merge k (edge (midpoint (m*((d+1)*k))) r d groups) (d+1)

theorem splitWords_eq (xs ys : List ℕ) (d : ℕ) (r : Bool) (w : Lane) :
    splitWords xs ys d r w = Axis.splitWords xs ys d r w := by
  simp only [splitWords,save_eq,edge_eq]
  rfl

/-- The recursion and thresholds of `Packed.verify`, with cached triangle rows. -/
def verify : ℕ → ℕ → ℕ → Lane → Lane → Bool
  | depth,n,e,p,q =>
      test true n 4 e q || test true n 5 e p || test false n 5 e p ||
        match depth with
        | 0 => false
        | k+1 =>
          verify k n (e+5) (edge (midpoint n) false 5 p) (edge (midpoint n) false 4 q) &&
          verify k n (e+5) (edge (midpoint n) true 5 p) (edge (midpoint n) true 4 q)

theorem verify_eq (depth n e : ℕ) (p q : Lane) :
    verify depth n e p q = Packed.verify depth n e p q := by
  induction depth generalizing e p q with
  | zero => rfl
  | succ depth ih => simp only [verify,edge_eq,ih,Packed.verify]

end Cache

/-- One error budget and the packed value and derivative rows for one chart. -/
structure Input where
  err : ℕ
  value : Packed.Lane
  deriv : Packed.Lane

def pack (e : ℕ) (p q : Controls ℤ) : Input :=
  ⟨e, Packed.words dims p, Packed.words dims q⟩

def Input.step (xs ys : List ℕ) (d : ℕ) (r : Bool) (w : Input) : Input :=
  ⟨w.err + d, Cache.splitWords xs ys d r w.value,
    Cache.splitWords xs ys d r w.deriv⟩

/-- Representation invariant at any node. `p,q` are the rounded controls;
`table` contains the exact real rows shared by value and derivative. -/
def Encloses (ds : List ℕ) (σ : ℝ) (k : ℕ) (s : ℝ) (b : Box) (w : Input) : Prop :=
  ∃ (M : ℝ) (table : ℕ → Controls ℝ) (p q : Controls ℤ),
    0 < M ∧
    (∀ z x, Maps b z x → ∀ j ≤ 5, tensor ds (table j) x =
      M * Checker.controls (z 0) (z 1) (z 2) (z 3) σ (slope false k) s j) ∧
    close (5::ds) w.err (rows table 0) p ∧ close (4::ds) w.err (rows table 1) q ∧
    Packed.valid ds p ∧ Packed.valid ds q ∧
    w.value = Packed.words ds p ∧ w.deriv = Packed.words ds q

/-- Root interface: no local coordinate conversions are needed by the table producer. -/
theorem root {σ s M : ℝ} {k e : ℕ} {table : ℕ → Controls ℝ} {p q : Controls ℤ}
    (hm : 0 < M)
    (ht : ∀ x : Params, ∀ j ≤ 5, tensor dims (table j) x =
      M * Checker.controls (x 0) (x 1) (x 2) (x 3) σ (slope false k) s j)
    (hp : close (5::dims) e (rows table 0) p) (hq : close (4::dims) e (rows table 1) q)
    (vp : Packed.valid dims p) (vq : Packed.valid dims q) :
    Encloses dims σ k s unitBox (pack e p q) := by
  refine ⟨M,table,p,q,hm,?_,hp,hq,vp,vq,rfl,rfl⟩
  intro z x h
  rw [h.unit]
  exact ht z

/-- The derivative can use rows 1 through 5 of the very same table.
Clamp unused indices so producers need only certify six words. -/
def fromWords (e : ℕ) (w : Packed.Lane) : Input :=
  ⟨e,fun j => w (min j 5),fun j => w (min (j+1) 5)⟩

private def shifted (u : ℕ → Controls ℤ) (offset : ℕ) : Controls ℤ
  | [] => 0
  | j::js => u (min (j+offset) 5) js

/-- Row-wise interface for a producer supplying six prepacked words. -/
theorem rootRows {σ s M : ℝ} {k e : ℕ} {table : ℕ → Controls ℝ}
    {u : ℕ → Controls ℤ} {w : Packed.Lane} (hm : 0 < M)
    (ht : ∀ j ≤ 5, ∀ x : Params, tensor dims (table j) x =
      M * Checker.controls (x 0) (x 1) (x 2) (x 3) σ (slope false k) s j)
    (hc : ∀ j ≤ 5, close dims e (table j) (u j))
    (hv : ∀ j ≤ 5, Bernstein.all dims (fun js => Packed.fits (u j js)))
    (hw : ∀ j ≤ 5, w j = Packed.packTensor dims (u j)) :
    Encloses dims σ k s unitBox (fromWords e w) := by
  have he : fromWords e w = pack e (shifted u 0) (shifted u 1) := by
    unfold fromWords pack
    refine congrArg₂ (Input.mk e) ?_ ?_
    · exact funext (fun j => hw _ (min_le_right j 5))
    · exact funext (fun j => hw _ (min_le_right (j+1) 5))
  have valid (o : ℕ) : Packed.valid dims (shifted u o) :=
    fun j => hv _ (min_le_right (j+o) 5)
  have near (d o : ℕ) (h : d+o = 5) : close (d::dims) e (rows table o) (shifted u o) := by
    intro j hj
    have hjo : j+o ≤ 5 := by omega
    simp only [rows,shifted,min_eq_left hjo]
    exact hc _ hjo
  rw [he]
  exact root hm (fun x j hj => ht j hj x) (near 5 0 rfl) (near 4 1 rfl) (valid 0) (valid 1)

private theorem rows_split (table : ℕ → Controls ℝ) (r : Bool) (d i offset : ℕ) :
    rows (fun j => bisect (mix (1/2)) r d i (table j)) offset =
    bisect (mix (1/2)) r d (i+1) (rows table offset) := by
  funext js
  cases js <;> rfl

theorem Encloses.step {xs ys : List ℕ} {d : ℕ} {σ s : ℝ} {k : ℕ} {b : Box} {w : Input}
    (h : Encloses (xs ++ d::ys) σ k s b w)
    (hm : 2 * mid (b xs.length) = (b xs.length).lo + (b xs.length).hi) (r : Bool) :
    Encloses (xs ++ d::ys) σ k s (child b xs.length r) (w.step xs ys d r) := by
  obtain ⟨M,t,p,q,hM,ht,hp,hq,vp,vq,wp,wq⟩ := h
  refine ⟨M,fun j => bisect (mix (1/2)) r d xs.length (t j),
    bisect average r d (xs.length+1) p, bisect average r d (xs.length+1) q,
    hM,?_,?_,?_,Packed.Axis.valid_split vp r,Packed.Axis.valid_split vq r,?_,?_⟩
  · intro z x hx j hj
    rw [tensor_split]
    exact ht z _ (hx.parent hm) j hj
  · rw [rows_split,Input.step,Nat.cast_add]
    exact tensor_error (5::xs) ys d hp r
  · rw [rows_split,Input.step,Nat.cast_add]
    exact tensor_error (4::xs) ys d hq r
  · rw [Input.step,Cache.splitWords_eq,wp,Packed.Axis.splitWords_correct vp]
  · rw [Input.step,Cache.splitWords_eq _ _ _ _ w.deriv,wq,Packed.Axis.splitWords_correct vq]

/-- Dispatch the four axes in `a,h,u,v` order. `Plan.check` ensures `i < 4`. -/
def Input.split (w : Input) (i : ℕ) (r : Bool) : Input :=
  match i with
  | 0 => w.step [] [5,10,10] 9 r
  | 1 => w.step [9] [10,10] 5 r
  | 2 => w.step [9,5] [10] 10 r
  | _ => w.step [9,5,10] [] 10 r

theorem Encloses.split {σ s : ℝ} {k i : ℕ} {b : Box} {w : Input}
    (h : Encloses dims σ k s b w) (hi : i < 4)
    (hm : 2 * mid (b i) = (b i).lo + (b i).hi) (r : Bool) :
    Encloses dims σ k s (child b i r) (w.split i r) := by
  rcases i with _|_|_|_|i
  · exact Encloses.step (xs := []) (ys := [5,10,10]) (d := 9) h hm r
  · exact Encloses.step (xs := [9]) (ys := [10,10]) (d := 5) h hm r
  · exact Encloses.step (xs := [9,5]) (ys := [10]) (d := 10) h hm r
  · exact Encloses.step (xs := [9,5,10]) (ys := []) (d := 10) h hm r
  · omega

/-- Materialize at most the six value and five derivative words. -/
def Input.save (w : Input) : Input := ⟨w.err,Cache.save 6 w.value,Cache.save 5 w.deriv⟩

theorem Input.save_eq (w : Input) : w.save = w := by
  simp only [Input.save,Cache.save_eq]

def Input.verify (depth : ℕ) (w : Input) : Bool :=
  let a := w.save
  Cache.verify depth (Packed.width dims) a.err a.value a.deriv

theorem Encloses.certified {σ s : ℝ} {k depth : ℕ} {b : Box} {w : Input}
    (h : Encloses dims σ k s b w) (ok : w.verify depth = true)
    {z : Point} {x : Params} (hx : Maps b z x) :
    Checker.Certified x (z 0) (z 1) (z 2) (z 3) σ (slope false k) s := by
  obtain ⟨M,t,p,q,hM,ht,hp,hq,vp,vq,wp,wq⟩ := h
  rw [Input.verify,Input.save_eq,Cache.verify_eq,wp,wq] at ok
  exact ⟨M,t,p,q,w.err,hM,ht z x hx,hp,hq,Packed.verify_sound depth dims vp vq ok⟩

/-- The single-slope analogue of the `IntegerReplay` subtree mask. -/
def uses (k : ℕ) : Plan → Bool
  | .ordinary j => decide (j = k)
  | .corner | .collar => false
  | .split _ l h => uses k l || uses k h

/-- `depth` limits only the univariate subdivisions. The plan itself sets
all parameter subdivisions. Corner and collar nodes are deferred by `AtLeaves`. -/
def visit (depth k : ℕ) (b : Box) (w : Input) : Plan → Bool
  | .ordinary j => if j = k then w.verify depth else true
  | .corner | .collar => true
  | .split i l h =>
      if uses k l || uses k h then
        let a := w.save
        decide (2 * mid (b i) = (b i).lo + (b i).hi) &&
        visit depth k (left b i) (a.split i false) l &&
        visit depth k (right b i) (a.split i true) h
      else true

/-- Banks are indexed by ordinary slope number and then by positivity of the
compact chart sign. The orientation σ is fixed for the entire bank. -/
abbrev Bank := ℕ → Bool → Input

noncomputable def sign (pos : Bool) : ℝ := if pos then 1 else -1

def Ready (σ : ℝ) (a : Bank) : Prop :=
  ∀ k < 11, ∀ pos, Encloses dims σ k (sign pos) unitBox (a k pos)

def run (depth : ℕ) (a : Bank) (t : Plan) : Bool :=
  (List.range 11).all fun k =>
    visit depth k unitBox (a k true) t && visit depth k unitBox (a k false) t

/-- Each leaf obtains its two chart certificates from exactly the visits
for the slope recorded there, even if its sibling uses a different slope. -/
theorem atLeaves {depth : ℕ} {σ : ℝ} {t : Plan} {b : Box}
    (plan : t.check false b = true)
    (calls : ∀ k < 11, uses k t = true → ∀ pos, ∃ w, Encloses dims σ k (sign pos) b w ∧
      visit depth k b w t = true) :
    t.AtLeaves (Test (regular σ) false) b := by
  induction t generalizing b with
  | ordinary j =>
    have hj : j < 11 := of_decide_eq_true plan
    apply Checker.test
    intro z hz _ s hs
    obtain ⟨x,hx,hm⟩ := coordinates hz
    obtain ⟨pos,rfl⟩ : ∃ pos, s = sign pos := by
      rcases hs with rfl|rfl
      · exact ⟨true,rfl⟩
      · exact ⟨false,rfl⟩
    obtain ⟨w,hw,ok⟩ := calls j hj (by simp [uses]) pos
    rw [visit,ite_eq_left rfl] at ok
    exact ⟨x,hx,hw.certified ok hm⟩
  | corner | collar => trivial
  | split i l h il ih =>
    simp only [Plan.check,Bool.and_eq_true,decide_eq_true_eq] at plan
    rw [Plan.AtLeaves]
    refine ⟨il plan.1.2 ?_,ih plan.2 ?_⟩ <;> intro k hk hu pos <;>
      have used : (uses k l || uses k h) = true := by simp [hu]
    all_goals
      obtain ⟨w,hw,ok⟩ := calls k hk used pos
      rw [visit,ite_eq_left used,Input.save_eq,Bool.and_eq_true,Bool.and_eq_true,
        decide_eq_true_eq] at ok
    · exact ⟨_,hw.split plan.1.1 ok.1.1 false,ok.1.2⟩
    · exact ⟨_,hw.split plan.1.1 ok.1.1 true,ok.2⟩

theorem run_sound {depth : ℕ} {σ : ℝ} {a : Bank} {t : Plan}
    (plan : t.check false unitBox = true) (ha : Ready σ a) (ok : run depth a t = true) :
    t.AtLeaves (Test (regular σ) false) unitBox := by
  apply atLeaves (depth := depth) plan
  simp only [run,List.all_eq_true,List.mem_range,Bool.and_eq_true] at ok
  intro k hk _ pos
  refine ⟨a k pos,ha k hk pos,?_⟩
  cases pos
  · exact (ok k hk).2
  · exact (ok k hk).1

/-- The two fixed ordinary plans use opposite orientations. -/
def check (depth : ℕ) (plus minus : Bank) : Bool :=
  run depth plus ordinary0 && run depth minus ordinary1

theorem normalChecks {depth : ℕ} {plus minus : Bank}
    (hp : Ready 1 plus) (hm : Ready (-1) minus) (ok : check depth plus minus = true) :
    NormalChecks := by
  rw [check,Bool.and_eq_true] at ok
  exact ⟨run_sound check_ordinary0 hp ok.1,run_sound check_ordinary1 hm ok.2⟩

#print axioms FivePairs.ChartTraversal.rootRows
#print axioms FivePairs.ChartTraversal.normalChecks
end FivePairs.ChartTraversal
