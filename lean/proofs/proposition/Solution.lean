-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.StatisticalMechanics.CellularAutomata.Rule84ModThreeCenterColumn

open D5.S3.StatisticalMechanics.CellularAutomata.Rule84ModThreeCenterColumn (A claim)

private theorem rule84ModThreeOrbit_eq_upstream (t : ℕ) (x : ℤ) :
    rule84ModThreeOrbit t x = A t x := by
  induction t generalizing x with
  | zero => rfl
  | succ t ih =>
    simp only [rule84ModThreeOrbit, A, ih] <;> rfl

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim, rule84ModThreeOrbit_eq_upstream] using
    D5.S3.StatisticalMechanics.CellularAutomata.Rule84ModThreeCenterColumn.result
