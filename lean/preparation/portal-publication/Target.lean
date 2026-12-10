import Mathlib.GroupTheory.OrderOfElement

/-- The sum of the least nonnegative residues over one multiplicative period. -/
noncomputable def mercaEvenOrderResidueSum (m a : ℕ) : ℕ :=
  ∑ i ∈ Finset.Icc 1 (orderOf (a : ZMod m)), a ^ i % m

/-- Merca's Conjecture 1, with both sides doubled to use natural numbers. -/
def wishpool_target_prop : Prop :=
  ∀ a m : ℕ, 0 < a → 0 < m → Nat.Coprime a m → Nat.Coprime (a - 1) m →
    Even (orderOf (a : ZMod m)) →
      2 * mercaEvenOrderResidueSum m a = m * orderOf (a : ZMod m)
