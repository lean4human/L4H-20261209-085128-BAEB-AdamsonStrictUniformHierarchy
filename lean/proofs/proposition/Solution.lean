-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S1.Words.GraphRepresentation.UniformHierarchy

open D5.S1.Words.GraphRepresentation.UniformHierarchy

theorem wishpool_solution : wishpool_target_prop := by
  intro k hk
  constructor
  · intro V finite decEq G hG
    exact (result k hk).1 V G hG
  · obtain ⟨s, hNext, hPrev⟩ := (result.{0} k hk).2
    let G := (membershipGraph (64 * k ^ 2)).comap (Subtype.val : s → _)
    exact ⟨s, inferInstance, inferInstance, G, hNext, hPrev⟩
