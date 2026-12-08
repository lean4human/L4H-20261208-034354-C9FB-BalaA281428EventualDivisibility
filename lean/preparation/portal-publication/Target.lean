import Mathlib.RingTheory.PowerSeries.Exp
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.Data.Nat.GCD.Basic

/-- Formal integration coefficient by coefficient, with the term of degree zero set to zero. -/
noncomputable def BalaA281428.integral (F : PowerSeries ℚ) : PowerSeries ℚ :=
  PowerSeries.mk fun
    | 0 => 0
    | k + 1 => PowerSeries.coeff k F / (k + 1 : ℚ)

/-- The normalized quartic hyperbolic cosine equation defining OEIS A281428. -/
def BalaA281428.IsSourceSeries (C : PowerSeries ℚ) : Prop :=
  let F := BalaA281428.integral (C ^ 4)
  PowerSeries.constantCoeff C = 1 ∧
    C = PowerSeries.C (1 / 2 : ℚ) *
      ((PowerSeries.exp ℚ).subst F + (PowerSeries.exp ℚ).subst (-F))

/-- The exponential generating function coefficient at degree `2 * n`. -/
noncomputable def BalaA281428.term (C : PowerSeries ℚ) (n : ℕ) : ℚ :=
  ((2 * n).factorial : ℚ) * PowerSeries.coeff (2 * n) C

/-- Peter Bala's first conjecture in the A281428 COMMENT of 3 March 2026. -/
def wishpool_target_prop : Prop :=
  (∃ C : PowerSeries ℚ, BalaA281428.IsSourceSeries C) ∧
  ∀ (C : PowerSeries ℚ), BalaA281428.IsSourceSeries C →
    ∀ (N : ℕ), 0 < N → Nat.Coprime N 6 →
      ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
        ∃ k : ℤ, BalaA281428.term C n = (N : ℚ) * (k : ℚ)
