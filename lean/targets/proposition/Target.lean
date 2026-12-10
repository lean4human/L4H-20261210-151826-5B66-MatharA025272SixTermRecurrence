import Mathlib

open scoped BigOperators

def a025272 : ℕ → ℤ
  | 0 => 0
  | 1 => 1
  | 2 => 1
  | 3 => 1
  | 4 => 2
  | n + 5 =>
    ∑ i : Fin (n + 4), a025272 (i.val + 1) * a025272 (n + 5 - (i.val + 1))
termination_by n => n
decreasing_by
  all_goals
    have := i.isLt
    omega

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 6 ≤ n →
    (n : ℤ) * a025272 n + ((n : ℤ) + 1) * a025272 (n - 1) +
      10 * (-2 * (n : ℤ) + 5) * a025272 (n - 2) +
      2 * (2 * (n : ℤ) - 9) * a025272 (n - 3) +
      2 * (12 * (n : ℤ) - 67) * a025272 (n - 4) +
      20 * ((n : ℤ) - 7) * a025272 (n - 5) = 0
