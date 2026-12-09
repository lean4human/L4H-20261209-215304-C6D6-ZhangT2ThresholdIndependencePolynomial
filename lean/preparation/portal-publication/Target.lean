import Mathlib

/-- A finite k-uniform hypergraph, with one edge for each member of its edge set. -/
structure ZhangT2.KHypergraph (k : ℕ) (V : Type*) [Fintype V] [DecidableEq V] where
  edges : Finset (Finset V)
  uniform : ∀ e ∈ edges, e.card = k

def ZhangT2.IsIndependent {k : ℕ} {V : Type*} [Fintype V] [DecidableEq V]
    (H : ZhangT2.KHypergraph k V) (S : Finset V) : Prop :=
  ∀ e ∈ H.edges, ¬ e ⊆ S

/-- Zhang, arXiv:2303.01024v1, Equation (8). -/
noncomputable def ZhangT2.indepPoly {k : ℕ} {V : Type*} [Fintype V] [DecidableEq V]
    (H : ZhangT2.KHypergraph k V) : Polynomial ℤ := by
  classical
  exact ∑ S ∈ (Finset.univ : Finset (Finset V)).filter
    (fun S => ZhangT2.IsIndependent H S), Polynomial.X ^ S.card

/-- Definition 4.1(T2), tested on each vertex subset of cardinality k. -/
def ZhangT2.IsT2Threshold {k : ℕ} {V : Type*} [Fintype V] [DecidableEq V]
    (H : ZhangT2.KHypergraph k V) : Prop :=
  ∃ (c : V → ℝ) (τ : ℝ), ∀ X : Finset V, X.card = k →
    (X ∈ H.edges ↔ τ < ∑ x ∈ X, c x)

def ZhangT2.Isomorphic {k : ℕ} {V W : Type*}
    [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W]
    (H : ZhangT2.KHypergraph k V) (K : ZhangT2.KHypergraph k W) : Prop :=
  ∃ σ : V ≃ W, ∀ e : Finset V, e ∈ H.edges ↔ e.map σ.toEmbedding ∈ K.edges

/-- Zhang, arXiv:2303.01024v1, the second question in §5, with k ≥ 3 as in §1. -/
def wishpool_target_prop : Prop :=
  ∀ (k : ℕ), 3 ≤ k →
    ∀ (V W : Type) [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W]
      (H : ZhangT2.KHypergraph k V) (K : ZhangT2.KHypergraph k W),
      ZhangT2.IsT2Threshold H →
      ZhangT2.IsT2Threshold K →
      ZhangT2.indepPoly H = ZhangT2.indepPoly K →
      ZhangT2.Isomorphic H K
