module

public import Rows

/-!
# Tabulated Bernstein subdivision for rescaled leaves

The specification recursively constructs the two boundary functions
of each de Casteljau triangle. In executable checks those functions
can repeatedly recompute earlier subdivisions. Here each entry is
computed once per split, with the central entry shared between halves.
Out-of-range indices keep the original definition so that both functions
are extensionally equal. The checker only reads in-range entries.
-/

@[expose] public section
namespace FivePairs.FastInputs
open Rescaled Bernstein Rows CornerEval

@[noinline] def row2 (v0 v1 v2 : Z) (fallback : ℕ → Z) : ℕ → Z
  | 0 => v0
  | 1 => v1
  | 2 => v2
  | i => fallback i

@[noinline] def split2 (p : ℕ → Z) : (ℕ → Z) × (ℕ → Z) :=
  let a00 := p 0
  let a01 := p 1
  let a02 := p 2
  let a10 := a00.mid a01
  let a11 := a01.mid a02
  let a20 := a10.mid a11
  (row2 a00 a10 a20 (side Z.mid false 2 p),
   row2 a20 a11 a02 (side Z.mid true 2 p))

theorem split2_eq (p : ℕ → Z) :
    split2 p = (side Z.mid false 2 p, side Z.mid true 2 p) := by
  apply Prod.ext <;> funext i <;>
    rcases i with _|⟨_|⟨_|i⟩⟩ <;> rfl

@[noinline] def row5 (v0 v1 v2 v3 v4 v5 : Z) (fallback : ℕ → Z) : ℕ → Z
  | 0 => v0
  | 1 => v1
  | 2 => v2
  | 3 => v3
  | 4 => v4
  | 5 => v5
  | i => fallback i

@[noinline] def split5 (p : ℕ → Z) : (ℕ → Z) × (ℕ → Z) :=
  let a00 := p 0
  let a01 := p 1
  let a02 := p 2
  let a03 := p 3
  let a04 := p 4
  let a05 := p 5
  let a10 := a00.mid a01
  let a11 := a01.mid a02
  let a12 := a02.mid a03
  let a13 := a03.mid a04
  let a14 := a04.mid a05
  let a20 := a10.mid a11
  let a21 := a11.mid a12
  let a22 := a12.mid a13
  let a23 := a13.mid a14
  let a30 := a20.mid a21
  let a31 := a21.mid a22
  let a32 := a22.mid a23
  let a40 := a30.mid a31
  let a41 := a31.mid a32
  let a50 := a40.mid a41
  (row5 a00 a10 a20 a30 a40 a50 (side Z.mid false 5 p),
   row5 a50 a41 a32 a23 a14 a05 (side Z.mid true 5 p))

theorem split5_eq (p : ℕ → Z) :
    split5 p = (side Z.mid false 5 p, side Z.mid true 5 p) := by
  apply Prod.ext <;> funext i <;>
    rcases i with _|⟨_|⟨_|⟨_|⟨_|⟨_|i⟩⟩⟩⟩⟩ <;> rfl

def verify : ℕ → (ℕ → Z) → (ℕ → Z) → Bool
  | 0, p, q => leaf p q
  | n+1, p, q => leaf p q ||
    (let u := split5 p
     let v := split2 q
     verify n u.1 v.1 && verify n u.2 v.2)

theorem verify_eq (n : ℕ) (p q : ℕ → Z) : verify n p q = certify n p q := by
  induction n generalizing p q with
  | zero => rfl
  | succ n ih => simp only [verify,certify,split5_eq,split2_eq,ih]

def attempt (w : Inputs) (depth : ℕ) (m : ℤ) : Bool :=
  decide (0 < w.t.lo) &&
    (decide (w.jMax^2 < 4*w.t.lo*w.l.lo) ||
      (decide (0 < m ∧ w.jMax < 2*w.t.lo*m ∧ 0 < (w.t.lo*m-w.jMax)*m+w.l.lo) &&
        verify depth (w.p m) (w.q m) && verify depth (w.p (-m)) (w.q (-m))))

theorem attempt_eq (w : Inputs) (depth : ℕ) (m : ℤ) :
    attempt w depth m = w.test depth m := by
  simp only [attempt,Inputs.test,verify_eq]

def check (w : Inputs) : Bool := [1,2,4,8].any (attempt w 18)

theorem check_eq (w : Inputs) : check w = w.check := by
  have h : attempt w 18 = w.test 18 := funext (attempt_eq w 18)
  rw [check,h,Inputs.check]

#print axioms FivePairs.FastInputs.check_eq

def pass (t : Table) (flip : Bool) (sg : ℤ) (j : ℕ) (box : Cover.Box) : Bool :=
  let z := FaceInputs.vars sg j box
  check (t.inputs (if flip then opposite z else z) (FaceInputs.sqrtRadius j box))

theorem pass_eq (t : Table) (flip : Bool) (sg : ℤ) (j : ℕ) (box : Cover.Box) :
    pass t flip sg j box = t.pass flip sg j box := by
  simp only [pass,Table.pass,check_eq]

def cell (b : Bank) (sg : ℤ) (j i : ℕ) (box : Cover.Box) : Bool :=
  match i with
  | 0 => check (enclose (FaceInputs.vars sg j box) (FaceInputs.sqrtRadius j box))
  | 1 => pass b.one false sg j box
  | 2 => pass b.one true sg j box
  | 3 => pass b.half false sg j box
  | 4 => pass b.half true sg j box
  | 5 => pass b.two false sg j box
  | 6 => pass b.two true sg j box
  | _ => false

theorem cell_eq (b : Bank) (sg : ℤ) (j i : ℕ) (box : Cover.Box) :
    cell b sg j i box = b.check sg j i box := by
  unfold cell Bank.check
  split <;> simp only [pass_eq,check_eq]

def tree (b : Bank) (sg : ℤ) (j : ℕ) (box : Cover.Box) : Cover.Plan → Bool
  | .ordinary i => cell b sg j i box
  | .corner | .collar => false
  | .split i l h => tree b sg j (Cover.left box i) l && tree b sg j (Cover.right box i) h

theorem tree_eq (b : Bank) (sg : ℤ) (j : ℕ) (box : Cover.Box) (p : Cover.Plan) :
    tree b sg j box p = b.tree sg j box p := by
  induction p generalizing box with
  | ordinary i => exact cell_eq b sg j i box
  | corner | collar => rfl
  | split i l h il ih => simp only [tree,Bank.tree,il,ih]

#print axioms FivePairs.FastInputs.tree_eq

end FivePairs.FastInputs
