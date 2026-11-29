import Mathlib

/- Author-side closed statement draft; NOT elaborated, audited, admitted, or ready.
   Complete note.tex at 27ffa42e81db48a2904e1560f6b1c6dd4a105566.
   Index r represents the positive measurement length n=r+1. -/
noncomputable section
open scoped BigOperators
open Matrix
namespace PointerDraft

def psd {d : ℕ} (A : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  Aᴴ = A ∧ ∀ z : Fin d → ℂ,
    0 ≤ (∑ i, ∑ j, star (z i) * A i j * z j).re

def density {d : ℕ} (ρ : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  psd ρ ∧ Matrix.trace ρ = 1

def projection {d : ℕ} (A : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  Aᴴ = A ∧ A * A = A

def effect {d : ℕ} (A : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  psd A ∧ psd (1 - A)

def c : ℕ → ℝ
  | 0 => 0
  | r + 1 => (1 + c r) ^ 2 / (8 * (1 - c r))

def nested {d : ℕ} :
    (r : ℕ) → (Fin (r + 1) → Matrix (Fin d) (Fin d) ℂ) →
      Matrix (Fin d) (Fin d) ℂ
  | 0, A => A 0
  | r + 1, A => (1 / 2 : ℂ) •
      (A 0 * nested r (fun i => A i.succ) + nested r (fun i => A i.succ) * A 0)

def mean {d r : ℕ} (ρ : Matrix (Fin d) (Fin d) ℂ)
    (A : Fin (r + 1) → Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  (Matrix.trace (ρ * nested r A)).re

def realOuter {d : ℕ} (v : Fin d → ℝ) : Matrix (Fin d) (Fin d) ℂ :=
  fun i j => (v i : ℂ) * (v j : ℂ)

def projectionValues : Set ℝ :=
  {x | ∃ (r d : ℕ), 0 < d ∧
    ∃ (ρ : Matrix (Fin d) (Fin d) ℂ)
      (A : Fin (r + 1) → Matrix (Fin d) (Fin d) ℂ),
      density ρ ∧ (∀ i, projection (A i)) ∧ mean ρ A = x}

end PointerDraft
open PointerDraft

/-- Positive contractions have the same finite-length exact extrema. -/
def wishpool_target_prop : Prop :=
  (∀ (r d : ℕ), 0 < d →
    ∀ (ρ : Matrix (Fin d) (Fin d) ℂ)
      (A : Fin (r + 1) → Matrix (Fin d) (Fin d) ℂ),
      density ρ → (∀ i, effect (A i)) →
        (Matrix.trace (ρ * nested r A)).im = 0 ∧
        -c r ≤ mean ρ A ∧ mean ρ A ≤ 1) ∧
  (∀ r : ℕ, ∃ (d : ℕ), 0 < d ∧
    ∃ (ρ : Matrix (Fin d) (Fin d) ℂ)
      (A : Fin (r + 1) → Matrix (Fin d) (Fin d) ℂ),
      density ρ ∧ (∀ i, effect (A i)) ∧ mean ρ A = -c r) ∧
  (∀ r : ℕ, ∃ (d : ℕ), 0 < d ∧
    ∃ (ρ : Matrix (Fin d) (Fin d) ℂ)
      (A : Fin (r + 1) → Matrix (Fin d) (Fin d) ℂ),
      density ρ ∧ (∀ i, effect (A i)) ∧ mean ρ A = 1)
