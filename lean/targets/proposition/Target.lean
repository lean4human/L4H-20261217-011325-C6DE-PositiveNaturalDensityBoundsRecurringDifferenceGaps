import Mathlib

def wishpool_target_prop : Prop := by
  classical
  let recurringDifferences (A : Set ℕ) : Set ℤ :=
    {d : ℤ | Set.Infinite {ab : ℕ × ℕ |
      ab.1 ∈ A ∧ ab.2 ∈ A ∧ (ab.1 : ℤ) - (ab.2 : ℤ) = d}}
  let positiveNaturalDensity (A : Set ℕ) : Prop :=
    ∃ δ : ℝ, 0 < δ ∧
      Filter.Tendsto
        (fun N : ℕ => (((Finset.range N).filter (fun a => a ∈ A)).card : ℝ) / (N : ℝ))
        Filter.atTop (nhds δ)
  exact
    ∀ A : Set ℕ, positiveNaturalDensity A →
      ∃ H : ℕ, 0 < H ∧ ∀ z : ℤ, ∃ d : ℤ,
        d ∈ recurringDifferences A ∧ z ≤ d ∧ d < z + (H : ℤ)
