import Mathlib

/- Author-side statement draft; NOT elaborated, audited, admitted, or ready.
   Lemma 3, note.tex at a9108ce1a366ade2b3b06b8424322a0c60b4a61c. -/
open scoped BigOperators
open Matrix

noncomputable def Request78.factor : Matrix (Fin 4) (Fin 2) ℂ :=
  !![1, 0; 0, 1; 3 / 5, 4 / 5; 3 / 5, 4 * Complex.I / 5]

noncomputable def Request78.referenceGram : Matrix (Fin 4) (Fin 4) ℂ := Request78.factor * Request78.factorᴴ

noncomputable def Request78.unitary {g : ℕ} (V : Matrix (Fin g) (Fin g) ℂ) : Prop :=
  V * Vᴴ = 1 ∧ Vᴴ * V = 1

noncomputable def Request78.correlation {g : ℕ} (V : Fin 4 → Matrix (Fin g) (Fin g) ℂ)
    (j k : Fin 4) : ℂ :=
  Matrix.trace (V j * (V k)ᴴ) / (g : ℂ)


/-- On the nonempty finite 4×4 index set, an entry witness is equivalent
  to the stated maximum being at least 1/144. -/
def wishpool_target_prop : Prop :=
  ∀ g : ℕ, 0 < g →
    ∀ V : Fin 4 → Matrix (Fin g) (Fin g) ℂ,
      (∀ j, Request78.unitary (V j)) →
      ∃ j k : Fin 4,
        (1 / 144 : ℝ) ≤ ‖Request78.correlation V j k - Request78.referenceGram j k‖
