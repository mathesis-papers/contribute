import Mathlib

/- Author-side closed statement draft; NOT elaborated, audited, admitted, or ready.
   Full note.tex at a685751e0c0e1e748e313a8ddfee784adfa42573.
   Cyclic coordinates and conjugate-linear-first inner product are explicit. -/
noncomputable section
open scoped BigOperators
namespace AlmostFlatDraft

def s (d : ℕ) : ℝ := Real.sqrt ((d : ℝ) + 1)
def C (d : ℕ) : ℝ := s d + 1
def L (d : ℕ) : ℝ := s d * C d

def phase (d : ℕ) [NeZero d] (r : ZMod d) : ℂ :=
  Complex.exp (((2 * Real.pi * (r.val : ℝ) / (d : ℝ) : ℝ) : ℂ) * Complex.I)

def ansatz (d : ℕ) [NeZero d] (v : ZMod d → ℂ) : Prop :=
  v 0 = Complex.I * (Real.sqrt (s d + 2) : ℂ) ∧
  (∀ r, r ≠ 0 → ‖v r‖ = 1) ∧
  (∀ r, v (-r) = -star (v r))

def normalized (d : ℕ) [NeZero d] (v : ZMod d → ℂ) : ZMod d → ℂ :=
  fun r => v r / (Real.sqrt (L d) : ℂ)

/-- Equals ⟨v, X^a Z^b v⟩ for (Xv)_r=v_(r-1), (Zv)_r=ω^r v_r. -/
def overlap (d : ℕ) [NeZero d] (v : ZMod d → ℂ) (a b : ZMod d) : ℂ :=
  ∑ r, star (v (r + a)) * v r * phase d (b * r)

def sic (d : ℕ) [NeZero d] (ψ : ZMod d → ℂ) : Prop :=
  (∑ r, ‖ψ r‖ ^ 2) = 1 ∧
  ∀ a b : ZMod d, (a ≠ 0 ∨ b ≠ 0) → ‖overlap d ψ a b‖ = 1 / s d

/-- The positive symmetric Weyl phase; division by 2 takes place in ZMod d. -/
def displacementOverlap (d : ℕ) [NeZero d] (ψ : ZMod d → ℂ)
    (a b : ZMod d) : ℂ :=
  phase d (a * b * (2 : ZMod d)⁻¹) * overlap d ψ a b

def A (d : ℕ) [NeZero d] (v : ZMod d → ℂ) (k : ZMod d) : ℂ :=
  overlap d v (-(2 * k)) 0

def E (d : ℕ) [NeZero d] (v : ZMod d → ℂ) (a b : ZMod d) : ℝ :=
  ‖overlap d v a b‖ ^ 2 - C d ^ 2

def P (d : ℕ) [NeZero d] (v : ZMod d → ℂ) : ℝ :=
  ∑ a : ZMod d, if a = 0 then 0 else E d v a 0

def Q (d : ℕ) [NeZero d] (v : ZMod d → ℂ) : ℝ :=
  (1 / (d : ℝ)) * ∑ a : ZMod d, ∑ b : ZMod d,
    if a = 0 then 0 else
      Real.cos (2 * Real.pi * (a.val : ℝ) * (b.val : ℝ) / (d : ℝ)) * E d v a b

def squaredError (d : ℕ) [NeZero d] (v : ZMod d → ℂ) : ℝ :=
  ∑ k : ZMod d, if k = 0 then 0 else ‖A d v k - (C d : ℂ) * v k ^ 2‖ ^ 2

end AlmostFlatDraft
open AlmostFlatDraft

/-- The signed sum over all nonzero clock labels, in the positive symmetric Weyl phase. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) [NeZero d], 2 ≤ d → Odd d →
    ∀ v : ZMod d → ℂ, ansatz d v → sic d (normalized d v) →
      ∀ a : ZMod d, a ≠ 0 →
        (∑ b : ZMod d, if b = 0 then 0 else
          displacementOverlap d (normalized d v) a b) =
        -(s d : ℂ) * overlap d (normalized d v) a 0
