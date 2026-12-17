import Mathlib

/-- Two distinct partitions of the same vertex set into a pair of disjoint edges. -/
def E643.hasGeneralizedFourCycle {n : ℕ} (edges : Finset (Finset (Fin n))) : Prop :=
  ∃ a ∈ edges, ∃ b ∈ edges, ∃ c ∈ edges, ∃ d ∈ edges,
    a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d ∧
    Disjoint a b ∧ Disjoint c d ∧ a ∪ b = c ∪ d

/-- The maximum size of a simple uniform family avoiding this configuration. -/
noncomputable def E643.extremalNumber (n t : ℕ) : ℕ := by
  classical
  exact (((Finset.univ : Finset (Fin n)).powersetCard t).powerset.filter
    (fun edges => ¬ E643.hasGeneralizedFourCycle edges)).sup Finset.card

/-- The least edge count that forces the configuration in every such family. -/
noncomputable def E643.forcingThreshold (n t : ℕ) : ℕ :=
  E643.extremalNumber n t + 1

def wishpool_target_prop : Prop :=
  ∀ t : ℕ, 4 ≤ t → ∃ cutoff : ℕ, ∀ n : ℕ, cutoff < n →
    E643.forcingThreshold n t = (n - 1).choose (t - 1) + (n - 1) / t + 1
