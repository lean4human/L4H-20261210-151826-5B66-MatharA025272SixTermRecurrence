-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S1.Recurrence.Algebraic.MatharA025272SixTermRecurrence

open scoped BigOperators

private theorem a025272_eq (n : ℕ) :
    a025272 n = D5.S1.Recurrence.Algebraic.MatharA025272SixTermRecurrence.a025272 n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : 5 ≤ n
    · obtain ⟨k, rfl⟩ : ∃ k : ℕ, n = k + 5 := ⟨n - 5, by omega⟩
      rw [a025272, D5.S1.Recurrence.Algebraic.MatharA025272SixTermRecurrence.a025272]
      apply Finset.sum_congr rfl
      intro i _
      have hi := i.isLt
      rw [ih (i.val + 1) (by omega), ih (k + 5 - (i.val + 1)) (by omega)]
    · interval_cases n <;> rw [a025272, D5.S1.Recurrence.Algebraic.MatharA025272SixTermRecurrence.a025272]

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  simpa only [a025272_eq] using
    (D5.S1.Recurrence.Algebraic.MatharA025272SixTermRecurrence.mathar_recurrence n hn)
