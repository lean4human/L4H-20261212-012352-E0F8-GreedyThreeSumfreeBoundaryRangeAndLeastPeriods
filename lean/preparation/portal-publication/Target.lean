import Mathlib

private def forbiddenTriple (earlier : List Nat) (n : Nat) : Bool :=
  earlier.any fun a => earlier.any fun b => earlier.any fun c =>
    decide (a < b ∧ b < c ∧ a + b + c = n)

private theorem nextExists (earlier : List Nat) :
    ∃ n, earlier.headD 0 < n ∧ forbiddenTriple earlier n = false := by
  refine ⟨3 * earlier.sum + earlier.headD 0 + 1, by omega, ?_⟩
  rw [Bool.eq_false_iff]
  intro h
  have hsum : ∃ a ∈ earlier, ∃ b ∈ earlier, ∃ c ∈ earlier,
      a < b ∧ b < c ∧ a + b + c = 3 * earlier.sum + earlier.headD 0 + 1 := by
    simpa [forbiddenTriple, List.any_eq_true] using h
  obtain ⟨a, ha, b, hb, c, hc, _, _, htotal⟩ := hsum
  have haBound := List.le_sum_of_mem ha
  have hbBound := List.le_sum_of_mem hb
  have hcBound := List.le_sum_of_mem hc
  omega

-- Prefixes store the largest accepted value first.
private def greedyPrefixFor (d : Nat) : Nat → List Nat :=
  Nat.rec [(d - 1) + d, d - 1, 1]
    (fun _ earlier => Nat.find (nextExists earlier) :: earlier)

private def greedyMember (d z : Nat) : Prop :=
  ∃ n, z ∈ greedyPrefixFor d n

-- The lower bound b keeps only nonnegative translates of each first block entry.
private def blockContains (head firstBlock : List Nat) (m z : Nat) : Bool :=
  head.contains z || firstBlock.any (fun b => decide (b ≤ z ∧ z % m = b % m))

private def classifiedMember (d z : Nat) : Prop :=
  if d = 3 then blockContains [1, 2, 5, 6, 7] [11] 5 z = true
  else if d = 4 then blockContains [1, 3, 7, 8, 9, 10, 15] [29, 35, 36] 27 z = true
  else if d = 5 then
    blockContains [1, 4, 9, 10, 11, 12, 13, 19, 37, 45, 46, 72, 79]
      [80, 81, 114, 115, 116, 123, 149, 150, 158, 176] 104 z = true
  else
    (z = 1 ∨ z = d - 1 ∨ (2 * d - 1 ≤ z ∧ z ≤ 3 * d - 2) ∨ z = 4 * d - 1) ∨
      ∃ q r : Nat, 1 ≤ q ∧ 2 * d - 2 ≤ r ∧ r ≤ 3 * d - 3 ∧ z = q * (8 * d - 3) + r

private def gapOnset (d : Nat) : Nat :=
  if d = 3 then 5 else if d = 5 then 13 else d + 3

private def gapPeriod (d : Nat) : Nat :=
  if d = 3 then 1 else if d = 4 then 3 else if d = 5 then 10 else d

private def valueIncrement (d : Nat) : Nat :=
  if d = 3 then 5 else if d = 4 then 27 else if d = 5 then 104 else 8 * d - 3

def wishpool_target_prop : Prop :=
  ∀ d : Nat, 3 ≤ d →
    let k := gapOnset d
    let p := gapPeriod d
    let m := valueIncrement d
    (∀ z, greedyMember d z ↔ classifiedMember d z) ∧
    (0 < k ∧ 0 < p ∧ 0 < m ∧
      ∃ s : Nat → Nat, StrictMono s ∧ (∀ z, greedyMember d z ↔ ∃ i, s i = z) ∧
        (∀ K P : Nat, 0 < P →
          ((∀ i, K ≤ i → (s (i + P + 1) - s (i + P)) = (s (i + 1) - s i)) ↔
            k ≤ K ∧ p ∣ P)) ∧
        (∀ q : Nat, 0 < q →
          ((∃ N : Nat, ∀ z, N ≤ z → (greedyMember d (z + q) ↔ greedyMember d z)) ↔
            m ∣ q)) ∧
        (∀ i, k ≤ i → s (i + p) = s i + m))
