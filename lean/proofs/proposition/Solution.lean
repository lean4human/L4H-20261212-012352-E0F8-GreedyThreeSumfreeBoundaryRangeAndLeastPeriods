-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S1.Words.Sumfree.GreedyThreeSumfreeBoundaryClassification

open D5.S1.Words.Sumfree.GreedyThreeSumfreeBoundaryClassification
  (classification correctedRange ExactPeriods preperiod period leastModulus)
open D5.S1.Words.Sumfree.GreedyThreeSumfreeGeneralFamily (S)

theorem wishpool_solution : wishpool_target_prop := by
  intro d hd
  change (∀ z, S 1 (d - 1) d z ↔ correctedRange d z) ∧
    ExactPeriods (S 1 (d - 1) d) (preperiod d) (period d) (leastModulus d)
  exact classification d hd
