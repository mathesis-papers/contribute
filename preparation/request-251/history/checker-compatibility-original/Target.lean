import Mathlib

/- Author-side closed statement draft; NOT elaborated, audited, admitted, or ready.
   Lemma 1 of note.tex at 6e0c87e41c581fd4e48baf22546173818331865d. -/
noncomputable section
open scoped BigOperators
open Matrix
namespace QuadrupoleDraft

def casimir (j : ℝ) : ℝ := j * (j + 1)

def commutator {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin d) (Fin d) ℂ := A * B - B * A

/-- The three cyclic equations imply the complete epsilon_abc commutation law. -/
def spinRelations {d : ℕ} (j : ℝ) (J : Fin 3 → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ a, (J a)ᴴ = J a) ∧
  commutator (J 0) (J 1) = Complex.I • J 2 ∧
  commutator (J 1) (J 2) = Complex.I • J 0 ∧
  commutator (J 2) (J 0) = Complex.I • J 1 ∧
  (∑ a, J a * J a) = (casimir j : ℂ) • (1 : Matrix (Fin d) (Fin d) ℂ)

def Q {d : ℕ} (j : ℝ) (J : Fin 3 → Matrix (Fin d) (Fin d) ℂ)
    (a b : Fin 3) : Matrix (Fin d) (Fin d) ℂ :=
  (1 / 2 : ℂ) • (J a * J b + J b * J a) -
    (if a = b then (casimir j / 3 : ℂ) • (1 : Matrix (Fin d) (Fin d) ℂ) else 0)

def sumSquares {d : ℕ} (j : ℝ) (J : Fin 3 → Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin d) (Fin d) ℂ := ∑ a, ∑ b, Q j J a b * Q j J a b

end QuadrupoleDraft
open QuadrupoleDraft

/-- General finite-dimensional spin-Casimir normalization, including the zero boundary. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ), 0 < d → ∀ (j : ℝ), 0 ≤ j →
    ∀ J : Fin 3 → Matrix (Fin d) (Fin d) ℂ, spinRelations j J →
      sumSquares j J =
        ((casimir j * (4 * casimir j - 3) / 6 : ℝ) : ℂ) •
          (1 : Matrix (Fin d) (Fin d) ℂ) ∧
      ((j = 0 ∨ j = 1 / 2) → sumSquares j J = 0)
