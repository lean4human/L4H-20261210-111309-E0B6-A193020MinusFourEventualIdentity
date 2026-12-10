-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Words.DoubleTailShuffleSupport

open D5.S1.Words
open D5.S1.Words.Complexity.ExactDecks.UpperBound.OverlapInfiltration

private theorem a193020_shuffles_agree (left right : List Bool) :
    OEISA193020.ordinaryShuffles left right = ordinaryShuffles left right := by
  induction left generalizing right with
  | nil => simp only [OEISA193020.ordinaryShuffles, ordinaryShuffles]
  | cons a left ih =>
    induction right with
    | nil => simp only [OEISA193020.ordinaryShuffles, ordinaryShuffles]
    | cons b right jh =>
      simp only [OEISA193020.ordinaryShuffles, ordinaryShuffles, ih, jh]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  simpa only [OEISA193020.distinctSelfShuffleCount, OEISA193020.binaryWord,
    EndpointShuffleSupport.distinctSelfShuffleCount, EndpointShuffleSupport.binaryWord,
    a193020_shuffles_agree] using DoubleTailShuffleSupport.result
