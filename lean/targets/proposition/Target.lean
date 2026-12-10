import Mathlib

/-- The digits of the ordinary binary numeral, most significant first. -/
def OEISA193020.binaryWord (n : Nat) : List Bool :=
  (Nat.digits 2 n).reverse.map (fun digit => digit == 1)

/-- Consume both words in order, keeping one entry for each interleaving. -/
def OEISA193020.ordinaryShuffles : List Bool → List Bool → List (List Bool)
  | [], right => [right]
  | left, [] => [left]
  | a :: left, b :: right =>
      (OEISA193020.ordinaryShuffles left (b :: right)).map (List.cons a) ++
        (OEISA193020.ordinaryShuffles (a :: left) right).map (List.cons b)
termination_by left right => left.length + right.length
decreasing_by all_goals simp_wf <;> omega

/-- Count each distinct output word of the self-shuffle once. -/
def OEISA193020.distinctSelfShuffleCount (n : Nat) : Nat :=
  let word := OEISA193020.binaryWord n
  ((OEISA193020.ordinaryShuffles word word).toFinset).card

def wishpool_target_prop : Prop :=
  ∃ K : Nat, 3 ≤ K ∧ ∀ k : Nat, K ≤ k →
    OEISA193020.distinctSelfShuffleCount (2 ^ k - 4) = k * (k - 1) / 2
