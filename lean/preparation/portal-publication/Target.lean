import Mathlib

open scoped BigOperators

/-- The generalized Rascal number from the binomial sum in Theorem 19. -/
def gibbsMiceliRascalNumber (n k j : ℤ) : ℤ :=
  if 0 ≤ j ∧ 0 ≤ k ∧ k ≤ n then
    ∑ r ∈ Finset.range (j.toNat + 1), (k.toNat.choose r : ℤ) * ((n - k).toNat.choose r : ℤ)
  else 0

/-- Conjecture 25 with a product identity on the full triangle and a quotient in the interior. -/
def wishpool_target_prop : Prop :=
  let R := gibbsMiceliRascalNumber
  ∃ E : ℤ → ℤ → ℤ → ℕ,
    (∀ n k j : ℤ, 2 ≤ n → 0 ≤ k → k ≤ n → 0 ≤ j →
      R n k j * R (n - 2) (k - 1) j =
        R (n - 1) k j * R (n - 1) (k - 1) j + (E n k j : ℤ)) ∧
    (∀ n j : ℤ, 2 ≤ n → 0 ≤ j →
      R (n - 2) (-1) j = 0 ∧ R (n - 2) (n - 1) j = 0 ∧
        E n 0 j = 0 ∧ E n n j = 0) ∧
    (∀ n k j : ℤ, 1 ≤ k → k < n → 0 ≤ j →
      0 < R (n - 2) (k - 1) j ∧
      (R n k j : ℚ) =
        ((R (n - 1) k j : ℚ) * (R (n - 1) (k - 1) j : ℚ) + (E n k j : ℚ)) /
          (R (n - 2) (k - 1) j : ℚ) ∧
      k * (n - k) * (E n k j : ℤ) =
        ∑ s ∈ Finset.range (j.toNat + 1), ∑ r ∈ Finset.range s,
          ((s : ℤ) - r) ^ 2 * (k.toNat.choose r : ℤ) * (k.toNat.choose s : ℤ) *
            ((n - k).toNat.choose r : ℤ) * ((n - k).toNat.choose s : ℤ)) ∧
    (∀ n k j : ℤ, 1 ≤ k → k < n → 1 ≤ j → 0 < E n k j) ∧
    (∀ n k : ℤ, E n k 0 = 0)
