module

public import Slope
public import Mathlib.Tactic.ComputeDegree
public import Mathlib.Algebra.Polynomial.Reverse

/-!
# Factorized coefficients for arbitrary projection slope

For each cubic coefficient multiplying (v^i), reverse the polynomial
in the projection variable at degree (3-i). The six independent entries
of the symmetric Bézout matrix then have bounds 5, 4, 3, 3, 2, 1.
Every determinant product has total degree bound 9, so discarding powers
above 5 in the reversed variable preserves all coefficients needed by
the fourth derivative. This is the calculation in `orbit-checks/sym.py`.
-/

@[expose] public section
namespace FivePairs.Nonzero
open Polynomial

/-- Taylor coefficients of orders zero through five. -/
@[ext] structure Jet (α : Type) where
  c0 : α
  c1 : α
  c2 : α
  c3 : α
  c4 : α
  c5 : α

namespace Jet
variable {α : Type}

instance [Add α] : Add (Jet α) where
  add a b := ⟨a.c0+b.c0,a.c1+b.c1,a.c2+b.c2,a.c3+b.c3,a.c4+b.c4,a.c5+b.c5⟩

instance [Sub α] : Sub (Jet α) where
  sub a b := ⟨a.c0-b.c0,a.c1-b.c1,a.c2-b.c2,a.c3-b.c3,a.c4-b.c4,a.c5-b.c5⟩

instance [Mul α] [Add α] : Mul (Jet α) where
  mul a b := ⟨a.c0*b.c0,
    a.c0*b.c1+a.c1*b.c0,
    a.c0*b.c2+a.c1*b.c1+a.c2*b.c0,
    a.c0*b.c3+a.c1*b.c2+a.c2*b.c1+a.c3*b.c0,
    a.c0*b.c4+a.c1*b.c3+a.c2*b.c2+a.c3*b.c1+a.c4*b.c0,
    a.c0*b.c5+a.c1*b.c4+a.c2*b.c3+a.c3*b.c2+a.c4*b.c1+a.c5*b.c0⟩

theorem add_c0 [Add α] (a b : Jet α) : (a+b).c0 =
    a.c0+b.c0 := rfl

theorem add_c1 [Add α] (a b : Jet α) : (a+b).c1 =
    a.c1+b.c1 := rfl

theorem add_c2 [Add α] (a b : Jet α) : (a+b).c2 =
    a.c2+b.c2 := rfl

theorem add_c3 [Add α] (a b : Jet α) : (a+b).c3 =
    a.c3+b.c3 := rfl

theorem add_c4 [Add α] (a b : Jet α) : (a+b).c4 =
    a.c4+b.c4 := rfl

theorem add_c5 [Add α] (a b : Jet α) : (a+b).c5 =
    a.c5+b.c5 := rfl

theorem sub_c0 [Sub α] (a b : Jet α) : (a-b).c0 =
    a.c0-b.c0 := rfl

theorem sub_c1 [Sub α] (a b : Jet α) : (a-b).c1 =
    a.c1-b.c1 := rfl

theorem sub_c2 [Sub α] (a b : Jet α) : (a-b).c2 =
    a.c2-b.c2 := rfl

theorem sub_c3 [Sub α] (a b : Jet α) : (a-b).c3 =
    a.c3-b.c3 := rfl

theorem sub_c4 [Sub α] (a b : Jet α) : (a-b).c4 =
    a.c4-b.c4 := rfl

theorem sub_c5 [Sub α] (a b : Jet α) : (a-b).c5 =
    a.c5-b.c5 := rfl

theorem mul_c0 [Mul α] [Add α] (a b : Jet α) : (a*b).c0 =
    a.c0*b.c0 := rfl

theorem mul_c1 [Mul α] [Add α] (a b : Jet α) : (a*b).c1 =
    a.c0*b.c1+a.c1*b.c0 := rfl

theorem mul_c2 [Mul α] [Add α] (a b : Jet α) : (a*b).c2 =
    a.c0*b.c2+a.c1*b.c1+a.c2*b.c0 := rfl

theorem mul_c3 [Mul α] [Add α] (a b : Jet α) : (a*b).c3 =
    a.c0*b.c3+a.c1*b.c2+a.c2*b.c1+a.c3*b.c0 := rfl

theorem mul_c4 [Mul α] [Add α] (a b : Jet α) : (a*b).c4 =
    a.c0*b.c4+a.c1*b.c3+a.c2*b.c2+a.c3*b.c1+a.c4*b.c0 := rfl

theorem mul_c5 [Mul α] [Add α] (a b : Jet α) : (a*b).c5 =
    a.c0*b.c5+a.c1*b.c4+a.c2*b.c3+a.c3*b.c2+a.c4*b.c1+a.c5*b.c0 := rfl

def scale [Mul α] (r : α) (u : Jet α) : Jet α :=
  ⟨r*u.c0,r*u.c1,r*u.c2,r*u.c3,r*u.c4,r*u.c5⟩

noncomputable def read (p : ℝ[X]) : Jet ℝ :=
  ⟨p.coeff 0,p.coeff 1,p.coeff 2,p.coeff 3,p.coeff 4,p.coeff 5⟩

theorem read_add (p q : ℝ[X]) : read (p+q) = read p + read q := by
  simp only [read,coeff_add]
  rfl

theorem read_sub (p q : ℝ[X]) : read (p-q) = read p - read q := by
  simp only [read,coeff_sub]
  rfl

theorem read_mul (p q : ℝ[X]) : read (p*q) = read p * read q := by
  simp only [read,coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk,
    Finset.sum_range_succ,Finset.sum_range_zero,zero_add]
  rfl

end Jet

/-- A degree bound with the corresponding leading six coefficients. -/
structure Spec (p : ℝ[X]) (m : ℕ) (c : Jet ℝ) : Prop where
  bound : p.natDegree ≤ m
  coeff : Jet.read (reflect m p) = c

namespace Spec
variable {p q : ℝ[X]} {m l : ℕ} {c d : Jet ℝ}

theorem add (h : Spec p m c) (g : Spec q m d) : Spec (p+q) m (c+d) :=
  ⟨(natDegree_add_le _ _).trans (max_le h.bound g.bound),
    by rw [reflect_add, Jet.read_add, h.coeff, g.coeff]⟩

theorem sub (h : Spec p m c) (g : Spec q m d) : Spec (p-q) m (c-d) :=
  ⟨(natDegree_sub_le _ _).trans (max_le h.bound g.bound),
    by rw [reflect_sub, Jet.read_sub, h.coeff, g.coeff]⟩

theorem mul (h : Spec p m c) (g : Spec q l d) : Spec (p*q) (m+l) (c*d) :=
  ⟨natDegree_mul_le.trans (Nat.add_le_add h.bound g.bound),
    by rw [reflect_mul _ _ h.bound g.bound, Jet.read_mul, h.coeff, g.coeff]⟩

end Spec

section Formulas
variable {α : Type}

def symdet [Add α] [Sub α] [Mul α] (A B C D E F : α) : α :=
  A*(D*F-E*E)-B*(F*B-E*C)+C*(B*E-D*C)

def bezdet [Add α] [Sub α] [Mul α] (f g : Fin 4 → α) : α :=
  let m := fun i j => f i * g j - g i * f j
  symdet (m 0 1) (m 0 2) (m 0 3) (m 1 2 + m 0 3) (m 1 3) (m 2 3)

variable [CommRing α]

def first (a b d h W k : α) : Fin 4 → Jet α :=
  let N := 1-a^2
  ![⟨1, 0, N*(1-a*h^2), -(N^2*h^2*b), 0, 0⟩,
    ⟨-3*k, 2*N*h*d, -(N*(2*h*W+k*(1-a*h^2))), 0, 0, 0⟩,
    ⟨3*k^2+a, N*(b-2*k*h*d), 0, 0, 0, 0⟩,
    ⟨-k*(k^2+a), 0, 0, 0, 0, 0⟩]

def second (a b d h W k : α) : Fin 4 → Jet α :=
  let N := 1-a^2
  ![⟨0, N*h*d, -(2*N*h*W), -(N^2*h*d), 0, 0⟩,
    ⟨a, N*(2*b-2*k*h*d), N*(h^2-a+2*h*k*W), 0, 0, 0⟩,
    ⟨-2*k*a, N*(h*d*k^2-2*k*b), 0, 0, 0, 0⟩,
    ⟨1+a*k^2, 0, 0, 0, 0, 0⟩]

/-- Unnormalized leading coefficients. Can also be evaluated on
symbolic inputs in a polynomial ring using just ring operations. -/
def numerator (a b d h W k : α) : Jet α :=
  bezdet (first a b d h W k) (second a b d h W k)

end Formulas

noncomputable def raw (a b d h W k : ℝ) : Jet ℝ :=
  (numerator a b d h W k).scale (-(1-a^2)^2)⁻¹

private theorem det_eq (f g : Cubic.Coeff) : (Cubic.bez f g).det = bezdet f g := by
  rw [Matrix.det_fin_three]
  simp [Cubic.bez,bezdet,symdet,Cubic.minor]
  ring

theorem spec_det {f g : Cubic.Coeff} {u v : Fin 4 → Jet ℝ}
    (hf : ∀ i : Fin 4, Spec (f i) (3-i.val) (u i))
    (hg : ∀ i : Fin 4, Spec (g i) (3-i.val) (v i)) :
    Spec (Cubic.bez f g).det 9 (bezdet u v) := by
  have A := ((hf 0).mul (hg 1)).sub ((hg 0).mul (hf 1))
  have B := ((hf 0).mul (hg 2)).sub ((hg 0).mul (hf 2))
  have C := ((hf 0).mul (hg 3)).sub ((hg 0).mul (hf 3))
  have D := (((hf 1).mul (hg 2)).sub ((hg 1).mul (hf 2))).add C
  have E := ((hf 1).mul (hg 3)).sub ((hg 1).mul (hf 3))
  have F := ((hf 2).mul (hg 3)).sub ((hg 2).mul (hf 3))
  rw [det_eq]
  exact ((A.mul ((D.mul F).sub (E.mul E))).sub (B.mul ((F.mul B).sub (E.mul C)))).add
    (C.mul ((B.mul E).sub (D.mul C)))

private theorem degree_inputs (a n h b d W k : ℝ) (i : Fin 4) :
    (Slope.first a n h b d W k i).natDegree ≤ 3-i.val ∧
    (Slope.second a n h b d W k i).natDegree ≤ 3-i.val := by
  fin_cases i <;> constructor <;> dsimp [Slope.first,Slope.second] <;> compute_degree!

private theorem rev_eq (m i : ℕ) : revAt m i = (if i ≤ m then m-i else i) := rfl

set_option maxHeartbeats 800000 in
theorem spec_numerator (a n h b d W k : ℝ) (hn : n^2 = 1-a^2) :
    Spec (Slope.elim a n h b d W k) 9 (numerator a b d h W k) := by
  have hn4 : n^4 = (1-a^2)^2 := by rw [← hn]; ring
  refine spec_det (u := first a b d h W k) (v := second a b d h W k) ?_ ?_
  · intro i
    refine ⟨(degree_inputs a n h b d W k i).1, ?_⟩
    fin_cases i <;> dsimp [first,Slope.first] <;>
      simp only [Jet.read, coeff_reflect, coeff_add, coeff_sub, coeff_C_mul, coeff_C,
        coeff_X_pow, coeff_X, hn4, hn] <;> norm_num [rev_eq]
  · intro i
    refine ⟨(degree_inputs a n h b d W k i).2, ?_⟩
    fin_cases i <;> dsimp [second,Slope.second] <;>
      simp only [Jet.read, coeff_reflect, coeff_add, coeff_sub, coeff_C_mul, coeff_C,
        coeff_X_pow, coeff_X, hn4, hn] <;> norm_num [rev_eq]

/-- The five coefficients one through five degrees below the leading
term of the normalized polynomial. The slope k can be any real number. -/
theorem coefficients (a n h b d W k : ℝ) (hn : n^2 = 1-a^2) :
    let q := Slope.Q a n h b d W k
    let c := raw a b d h W k
    q.coeff 8 = c.c1 ∧ q.coeff 7 = c.c2 ∧ q.coeff 6 = c.c3 ∧
    q.coeff 5 = c.c4 ∧ q.coeff 4 = c.c5 := by
  dsimp only [raw]
  rw [← (spec_numerator a n h b d W k hn).coeff]
  simp only [Slope.Q, coeff_C_mul, Jet.scale, Jet.read, coeff_reflect]
  exact ⟨rfl,rfl,rfl,rfl,rfl⟩

/-- To verify a proposed list of five coefficients it suffices to
verify polynomial identities with the common factor left intact.
No division or root extraction is needed for these identities. -/
theorem coefficients_of_numerator (a n h b d W k A B C D E : ℝ)
    (hn : n^2 = 1-a^2) (ha : a < 1) (hp : 0 < a)
    (matchRows :
      let u := numerator a b d h W k
      let z := -(1-a^2)^2
      u.c1 = z*A ∧ u.c2 = z*B ∧ u.c3 = z*C ∧ u.c4 = z*D ∧ u.c5 = z*E) :
    let q := Slope.Q a n h b d W k
    q.coeff 8 = A ∧ q.coeff 7 = B ∧ q.coeff 6 = C ∧ q.coeff 5 = D ∧ q.coeff 4 = E := by
  obtain ⟨h1,h2,h3,h4,h5⟩ := coefficients a n h b d W k hn
  obtain ⟨e1,e2,e3,e4,e5⟩ := matchRows
  dsimp only
  rw [h1,h2,h3,h4,h5]
  simp only [raw,Jet.scale,e1,e2,e3,e4,e5,inv_mul_cancel_left₀ (Slope.scale_ne hp ha),and_self]

#print axioms FivePairs.Nonzero.coefficients
#print axioms FivePairs.Nonzero.coefficients_of_numerator

section Map

variable {α β : Type} [CommRing α] [CommRing β]

namespace Jet

/-- Apply a ring homomorphism coefficient by coefficient. -/
def map (φ : α →+* β) (u : Jet α) : Jet β :=
  ⟨φ u.c0, φ u.c1, φ u.c2, φ u.c3, φ u.c4, φ u.c5⟩

@[simp] theorem map_add (φ : α →+* β) (u v : Jet α) :
    (u+v).map φ = u.map φ + v.map φ := by
  ext <;> simp only [map, add_c0, add_c1, add_c2, add_c3, add_c4, add_c5, _root_.map_add]

@[simp] theorem map_sub (φ : α →+* β) (u v : Jet α) :
    (u-v).map φ = u.map φ - v.map φ := by
  ext <;> simp only [map, sub_c0, sub_c1, sub_c2, sub_c3, sub_c4, sub_c5, _root_.map_sub]

@[simp] theorem map_mul (φ : α →+* β) (u v : Jet α) :
    (u*v).map φ = u.map φ * v.map φ := by
  ext <;> simp only [map, mul_c0, mul_c1, mul_c2, mul_c3, mul_c4, mul_c5, _root_.map_add, _root_.map_mul]

end Jet

theorem map_first (φ : α →+* β) (a b d h W k : α) (i : Fin 4) :
    (first a b d h W k i).map φ = first (φ a) (φ b) (φ d) (φ h) (φ W) (φ k) i := by
  have h₂ : φ 2 = 2 := by rw [show (2:α) = 1+1 by ring, map_add,map_one]; ring
  have h₃ : φ 3 = 3 := by rw [show (3:α) = 2+1 by ring, map_add,h₂,map_one]; ring
  fin_cases i <;> simp [first,Jet.map,h₂,h₃]

theorem map_second (φ : α →+* β) (a b d h W k : α) (i : Fin 4) :
    (second a b d h W k i).map φ = second (φ a) (φ b) (φ d) (φ h) (φ W) (φ k) i := by
  have h₂ : φ 2 = 2 := by rw [show (2:α) = 1+1 by ring, map_add,map_one]; ring
  fin_cases i <;> simp [second,Jet.map,h₂]

/-- Evaluation of symbolic numerator coefficients agrees with computing
the numerator on the evaluated inputs. -/
theorem map_numerator (φ : α →+* β) (a b d h W k : α) :
    (numerator a b d h W k).map φ =
    numerator (φ a) (φ b) (φ d) (φ h) (φ W) (φ k) := by
  simp only [numerator,bezdet,symdet,Jet.map_mul,Jet.map_sub,Jet.map_add,map_first,map_second]

end Map

#print axioms FivePairs.Nonzero.map_numerator

end FivePairs.Nonzero
