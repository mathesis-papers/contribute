import Mathlib

/- Author-side statement draft; NOT elaborated, audited, admitted, or ready.
   Lemma 1, note.tex at 548dd69218d6d2ce2ff80c06e5891eb4435c62d6.
   No spanning or linear-independence assumption is imposed. -/
open scoped BigOperators
open Matrix

noncomputable def Request552.gram {d n : ℕ} (v : Fin n → Fin d → ℂ) (i j : Fin n) : ℂ :=
  ∑ r, star (v i r) * v j r

noncomputable def Request552.psd {d : ℕ} (A : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  Aᴴ = A ∧ ∀ z : Fin d → ℂ,
    0 ≤ (∑ r, ∑ s, star (z r) * A r s * z s).re

noncomputable def Request552.povm {d k : ℕ} (M : Fin k → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ a, Request552.psd (M a)) ∧ ∑ a, M a = 1

noncomputable def Request552.probability {d : ℕ} (v : Fin d → ℂ)
    (A : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  (∑ r, ∑ s, star (v r) * A r s * v s).re

noncomputable def Request552.statistics {d n k : ℕ} (v : Fin n → Fin d → ℂ) :
    Set (Fin n → Fin k → ℝ) :=
  {p | ∃ M : Fin k → Matrix (Fin d) (Fin d) ℂ,
    Request552.povm M ∧ ∀ i a, p i a = Request552.probability (v i) (M a)}

noncomputable def Request552.successValues {d n : ℕ} (v : Fin n → Fin d → ℂ) (π : Fin n → ℝ) : Set ℝ :=
  {s | ∃ M : Fin n → Matrix (Fin d) (Fin d) ℂ,
    Request552.povm M ∧ s = ∑ i, π i * Request552.probability (v i) (M i)}


/-- Equal Gram matrices preserve every finite labelled POVM probability table
and the fixed-prior minimum-error optimum, also between different dimensions. -/
def wishpool_target_prop : Prop :=
  ∀ (d e n : ℕ) (v : Fin n → Fin d → ℂ) (w : Fin n → Fin e → ℂ),
    (∀ i, Request552.gram v i i = 1) →
    (∀ i, Request552.gram w i i = 1) →
    (∀ i j, Request552.gram v i j = Request552.gram w i j) →
    (∀ k : ℕ, 0 < k →
      Request552.statistics (k := k) v = Request552.statistics (k := k) w) ∧
    (∀ π : Fin n → ℝ, (∀ i, 0 ≤ π i) → (∑ i, π i) = 1 →
      sSup (Request552.successValues v π) = sSup (Request552.successValues w π))
