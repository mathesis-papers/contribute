import Mathlib.Data.Nat.Prime.Basic

def pellCandidate : ℕ → ℕ
  | 0 => 1
  | 1 => 2
  | n + 2 => 4 * pellCandidate (n + 1) - pellCandidate n

def wishpool_target_prop : Prop :=
  1310719 ∣ pellCandidate 65536 ∧
  (1 : ℕ) < 1310719 ∧
  1310719 < pellCandidate 65536 ∧
  ¬ Nat.Prime (pellCandidate 65536)
