import Mathlib

open Filter
open scoped BigOperators ArithmeticFunction.omega

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 2 ≤ k →
    ∀ᶠ n : ℕ in atTop,
      ∃ m ∈ Finset.Ico n (n + (∏ i ∈ Finset.range k, i.nth Nat.Prime)),
        k < ω m
