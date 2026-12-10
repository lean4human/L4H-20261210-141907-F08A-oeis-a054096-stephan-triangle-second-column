import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Int.Basic

open Finset
open scoped BigOperators

/-- The sum of the entries with column indices from zero through the row index. -/
def StephanA054096.rowSum (T : ℕ → ℕ → ℤ) (n : ℕ) : ℤ :=
  ∑ k ∈ range (n + 1), T n k

/-- The defining equations of the triangular array in OEIS A054090. -/
def StephanA054096.IsA054090Triangle (T : ℕ → ℕ → ℤ) : Prop :=
  (∀ n, T n 0 = 1) ∧
  (∀ n, T (n + 1) 1 = StephanA054096.rowSum T n) ∧
  ∀ n k, 2 ≤ k → k ≤ n →
    T n k = T n (k - 1) - (-1 : ℤ) ^ k * StephanA054096.rowSum T (n - k)

/-- The A006183 recurrence in the indexing that starts at one. -/
def StephanA054096.IsShiftedA006183 (B : ℕ → ℤ) : Prop :=
  B 1 = 1 ∧ B 2 = 2 ∧
  ∀ j, 3 ≤ j →
    B j = (j : ℤ) * B (j - 1) + (3 - (j : ℤ)) * B (j - 2)

/-- Ralf Stephan's A054096 conjecture for all rows with index at least two. -/
def wishpool_target_prop : Prop :=
  ∀ (T : ℕ → ℕ → ℤ) (B : ℕ → ℤ),
    StephanA054096.IsA054090Triangle T → StephanA054096.IsShiftedA006183 B →
      ∀ n, 2 ≤ n → T n 2 = B (n - 1)
