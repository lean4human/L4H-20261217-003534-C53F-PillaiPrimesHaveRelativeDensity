import Mathlib

def wishpool_target_prop : Prop :=
  ∃ c : ℝ, Filter.Tendsto
    (fun x : ℕ =>
      (({p : ℕ | p ≤ x ∧ Nat.Prime p ∧
          ∃ m : ℕ, 1 ≤ m ∧ ¬ Nat.ModEq m p 1 ∧
            p ∣ Nat.factorial m + 1} : Set ℕ).ncard : ℝ) /
        (({p : ℕ | p ≤ x ∧ Nat.Prime p} : Set ℕ).ncard : ℝ))
    Filter.atTop (nhds c)
