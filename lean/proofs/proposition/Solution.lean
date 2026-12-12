-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.StatisticalMechanics.FccPointGroupShells

/-- Plouffe's generating function for full point-group orbits on f.c.c. contact shells. -/
theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  change
    (1 - PowerSeries.X) * (1 - PowerSeries.X ^ 2)^2 * (1 - PowerSeries.X ^ 3) *
      (PowerSeries.mk fun n => (D5.S3.StatisticalMechanics.FccPointGroupShells.A n : ℤ)) =
      1 - PowerSeries.X ^ 5
  exact D5.S3.StatisticalMechanics.FccPointGroupShells.result
