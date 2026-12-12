-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import Batteries.Tactic.OpenPrivate
import D5.S3.Combinatorics.Hypergraphs.ZhangThresholdIndependenceRefutation

-- The source restricts k to at least 3. Use the k = 3 certificates from result.
open private H5 K5 h5_threshold k5_threshold polynomials_equal not_isomorphic
  from D5.S3.Combinatorics.Hypergraphs.ZhangThresholdIndependenceRefutation

private def asZhangT2 {k : ℕ} {V : Type} [Fintype V] [DecidableEq V]
    (H : D5.S3.Combinatorics.Hypergraphs.ZhangThresholdIndependenceRefutation.KHypergraph k V) :
    ZhangT2.KHypergraph k V :=
  ⟨H.edges, H.uniform⟩

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply not_isomorphic
  exact h 3 (by decide) (Fin 5) (Fin 5) (asZhangT2 H5) (asZhangT2 K5)
    h5_threshold k5_threshold polynomials_equal
