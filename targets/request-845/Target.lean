import Mathlib

/- Author-side closed statement draft; NOT elaborated, audited, admitted, or ready.
   Full note.tex at a685751e0c0e1e748e313a8ddfee784adfa42573.
   Cyclic coordinates and conjugate-linear-first inner product are explicit. -/
open scoped BigOperators

noncomputable def AlmostFlatDraft.s (d : ℕ) : ℝ := Real.sqrt ((d : ℝ) + 1)
noncomputable def AlmostFlatDraft.C (d : ℕ) : ℝ := AlmostFlatDraft.s d + 1
noncomputable def AlmostFlatDraft.L (d : ℕ) : ℝ := AlmostFlatDraft.s d * AlmostFlatDraft.C d

noncomputable def AlmostFlatDraft.phase (d : ℕ) [NeZero d] (r : ZMod d) : ℂ :=
  Complex.exp (((2 * Real.pi * (r.val : ℝ) / (d : ℝ) : ℝ) : ℂ) * Complex.I)

noncomputable def AlmostFlatDraft.ansatz (d : ℕ) [NeZero d] (v : ZMod d → ℂ) : Prop :=
  v 0 = Complex.I * (Real.sqrt (AlmostFlatDraft.s d + 2) : ℂ) ∧
  (∀ r, r ≠ 0 → ‖v r‖ = 1) ∧
  (∀ r, v (-r) = -star (v r))

noncomputable def AlmostFlatDraft.normalized (d : ℕ) [NeZero d] (v : ZMod d → ℂ) : ZMod d → ℂ :=
  fun r => v r / (Real.sqrt (AlmostFlatDraft.L d) : ℂ)

/-- Equals ⟨v, X^a Z^b v⟩ for (Xv)_r=v_(r-1), (Zv)_r=ω^r v_r. -/
noncomputable def AlmostFlatDraft.overlap (d : ℕ) [NeZero d] (v : ZMod d → ℂ) (a b : ZMod d) : ℂ :=
  ∑ r, star (v (r + a)) * v r * AlmostFlatDraft.phase d (b * r)

noncomputable def AlmostFlatDraft.sic (d : ℕ) [NeZero d] (ψ : ZMod d → ℂ) : Prop :=
  (∑ r, ‖ψ r‖ ^ 2) = 1 ∧
  ∀ a b : ZMod d, (a ≠ 0 ∨ b ≠ 0) → ‖AlmostFlatDraft.overlap d ψ a b‖ = 1 / AlmostFlatDraft.s d

/-- The positive symmetric Weyl phase; division by 2 takes place in ZMod d. -/
noncomputable def AlmostFlatDraft.displacementOverlap (d : ℕ) [NeZero d] (ψ : ZMod d → ℂ)
    (a b : ZMod d) : ℂ :=
  AlmostFlatDraft.phase d (a * b * (2 : ZMod d)⁻¹) * AlmostFlatDraft.overlap d ψ a b

noncomputable def AlmostFlatDraft.A (d : ℕ) [NeZero d] (v : ZMod d → ℂ) (k : ZMod d) : ℂ :=
  AlmostFlatDraft.overlap d v (-(2 * k)) 0

noncomputable def AlmostFlatDraft.E (d : ℕ) [NeZero d] (v : ZMod d → ℂ) (a b : ZMod d) : ℝ :=
  ‖AlmostFlatDraft.overlap d v a b‖ ^ 2 - AlmostFlatDraft.C d ^ 2

noncomputable def AlmostFlatDraft.P (d : ℕ) [NeZero d] (v : ZMod d → ℂ) : ℝ :=
  ∑ a : ZMod d, if a = 0 then 0 else AlmostFlatDraft.E d v a 0

noncomputable def AlmostFlatDraft.Q (d : ℕ) [NeZero d] (v : ZMod d → ℂ) : ℝ :=
  (1 / (d : ℝ)) * ∑ a : ZMod d, ∑ b : ZMod d,
    if a = 0 then 0 else
      Real.cos (2 * Real.pi * (a.val : ℝ) * (b.val : ℝ) / (d : ℝ)) * AlmostFlatDraft.E d v a b

noncomputable def AlmostFlatDraft.squaredError (d : ℕ) [NeZero d] (v : ZMod d → ℂ) : ℝ :=
  ∑ k : ZMod d, if k = 0 then 0 else ‖AlmostFlatDraft.A d v k - (AlmostFlatDraft.C d : ℂ) * v k ^ 2‖ ^ 2


/-- The signed sum over all nonzero clock labels, in the positive symmetric Weyl phase. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) [NeZero d], 2 ≤ d → Odd d →
    ∀ v : ZMod d → ℂ, AlmostFlatDraft.ansatz d v → AlmostFlatDraft.sic d (AlmostFlatDraft.normalized d v) →
      ∀ a : ZMod d, a ≠ 0 →
        (∑ b : ZMod d, if b = 0 then 0 else
          AlmostFlatDraft.displacementOverlap d (AlmostFlatDraft.normalized d v) a b) =
        -(AlmostFlatDraft.s d : ℂ) * AlmostFlatDraft.overlap d (AlmostFlatDraft.normalized d v) a 0
