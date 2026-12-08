-- trureturing-ref: e06a13acafb2078b0f9de23b9d7aeb845b287ea0
import Target
import D5.S3.Combinatorics.ShrunkenGrassmannianThreeCycleDiameter

private theorem cayleyPy4_reach_eq (m : ℕ) (x y : List Bool) :
    cayleyPy4Reach m x y =
      D5.S3.Combinatorics.ShrunkenGrassmannianThreeCycleDiameter.Reach 3 m x y := by
  induction m generalizing x y with
  | zero => rfl
  | succ m ih =>
    rw [cayleyPy4Reach, D5.S3.Combinatorics.ShrunkenGrassmannianThreeCycleDiameter.Reach]
    simp only [ih]
    rfl

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, cayleyPy4Eccentricity, cayleyPy4Diameter,
    cayleyPy4_reach_eq, cayleyPy4Vertex, cayleyPy4Center,
    D5.S3.Combinatorics.ShrunkenGrassmannianThreeCycleDiameter.claim,
    D5.S3.Combinatorics.ShrunkenGrassmannianThreeCycleDiameter.ecc,
    D5.S3.Combinatorics.ShrunkenGrassmannianThreeCycleDiameter.diam,
    D5.S3.Combinatorics.ShrunkenGrassmannianThreeCycleDiameter.IsVertex,
    D5.S3.ConceptDynamics.Completion.CommutingCompletionExchange.normalWord] using
      D5.S3.Combinatorics.ShrunkenGrassmannianThreeCycleDiameter.result
