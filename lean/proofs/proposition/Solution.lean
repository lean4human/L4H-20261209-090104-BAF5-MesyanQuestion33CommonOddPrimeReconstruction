-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Arith.ResidueRings.MesyanPrimeQuantale

theorem wishpool_solution : wishpool_target_prop := by
  intro p hp _ R S _ _ _ _ hQuantale
  letI : Fact p.Prime := ⟨hp⟩
  rcases (D5.S3.Arith.ResidueRings.MesyanPrimeQuantale.classify_prime
    (p := p) (q := p) (R := R) (S := S)).mp hQuantale with hRing | ⟨⟨eR⟩, ⟨eS⟩⟩
  · exact hRing
  · exact ⟨eR.symm.trans eS⟩
