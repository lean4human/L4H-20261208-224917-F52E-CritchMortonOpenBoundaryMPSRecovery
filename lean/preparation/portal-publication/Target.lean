import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.List.OfFn
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.RingTheory.MvPolynomial.Basic

open scoped Matrix

abbrev C9Word (n : ℕ) := Fin n → Fin 2

/-- The actual image of the translation-invariant open-boundary parametrization. -/
def c9OpenBoundary (n : ℕ) : Set (C9Word n → ℂ) :=
  {ψ | ∃ (A₀ A₁ : Matrix (Fin 2) (Fin 2) ℂ) (b₀ b₁ : Fin 2 → ℂ),
    ψ = fun w => dotProduct b₀
      ((List.ofFn fun i => (![A₀, A₁] : Fin 2 → Matrix (Fin 2) (Fin 2) ℂ) (w i)).prod
        *ᵥ b₁)}

def c9RealCoordinates {n : ℕ} (ψ : C9Word n → ℂ) : C9Word n ⊕ C9Word n → ℝ :=
  Sum.elim (fun w => (ψ w).re) (fun w => (ψ w).im)

/-- Tracing out both exteriors gives the Gram matrix of the amplitude columns. -/
noncomputable def c9ReducedDensity {n : ℕ} (p k q : ℕ) (h : (p + k) + q = n)
    (ψ : C9Word n → ℂ) : Matrix (C9Word k) (C9Word k) ℂ :=
  let C : Matrix (C9Word k) (C9Word p × C9Word q) ℂ := fun u ab =>
    let w := Fin.append (Fin.append ab.1 u) ab.2
    ψ (fun i => w (Fin.cast h.symm i))
  C * Cᴴ

def c9SamePhase {n : ℕ} (φ ψ : C9Word n → ℂ) : Prop :=
  ∃ z : ℂ, ‖z‖ = 1 ∧ φ = z • ψ

def wishpool_target_prop : Prop :=
  ∀ m : ℕ, ∃ P : MvPolynomial (C9Word (3 + m) ⊕ C9Word (3 + m)) ℝ,
    P ≠ 0 ∧
    let G : Set (c9OpenBoundary (3 + m)) :=
      {ψ | MvPolynomial.eval (c9RealCoordinates ψ.val) P ≠ 0}
    G.Nonempty ∧ IsOpen G ∧ Dense G ∧
    ∀ ψ : c9OpenBoundary (3 + m), ψ ∈ G →
      ψ.val ≠ 0 ∧
      (∀ p q : ℕ, p + q = m → ∀ h : (p + 3) + q = 3 + m,
        ∀ φ : c9OpenBoundary (3 + m),
          c9ReducedDensity p 3 q h φ.val = c9ReducedDensity p 3 q h ψ.val ↔
            c9SamePhase φ.val ψ.val) ∧
      (∀ p q : ℕ, p + q = m + 1 → ∀ h : (p + 2) + q = 3 + m,
        ∃ φ : c9OpenBoundary (3 + m), φ.val ≠ 0 ∧
          c9ReducedDensity p 2 q h φ.val = c9ReducedDensity p 2 q h ψ.val ∧
            ¬ c9SamePhase φ.val ψ.val) ∧
      (∀ p q : ℕ, p + q = m + 2 → ∀ h : (p + 1) + q = 3 + m,
        ∃ φ : c9OpenBoundary (3 + m), φ.val ≠ 0 ∧
          c9ReducedDensity p 1 q h φ.val = c9ReducedDensity p 1 q h ψ.val ∧
            ¬ c9SamePhase φ.val ψ.val)
