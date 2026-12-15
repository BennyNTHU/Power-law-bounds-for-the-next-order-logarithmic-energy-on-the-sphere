import PerBoxGainProof.Enclosures.Library.Assemble
/-! A2 final join (2026-12-14): kernel-friendly completeness check.
`List.mergeSort` is defined by well-founded recursion, so `decide +kernel` cannot reduce
`numericalLines Archive.branch1 = a.rows.mergeSort (· ≤ ·)` (the reduction is stuck, not slow).
Here the rows of a tree of `CheckedArchiveLines` are merged by a structurally recursive merge,
and the archive lines are compared with that list. Same conclusion as `certificate_of_lines`. -/
namespace BoxTrial
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast

/-- `mergeAux x k ys` = merge of `x :: xs` with `ys`, where `k = mergeNat xs`. Structural in `ys`. -/
def mergeAux (x : ℕ) (k : List ℕ → List ℕ) : List ℕ → List ℕ
  | [] => x :: k []
  | y :: ys => if Nat.ble x y then x :: k (y :: ys) else y :: mergeAux x k ys

/-- Merge of two lists of naturals (sorted output for sorted inputs). Structural in the first list. -/
def mergeNat : List ℕ → List ℕ → List ℕ
  | [], ys => ys
  | x :: xs, ys => mergeAux x (mergeNat xs) ys

theorem mem_mergeAux (x : ℕ) (xs : List ℕ) (k : List ℕ → List ℕ)
    (hk : ∀ zs n, n ∈ k zs → n ∈ xs ∨ n ∈ zs) :
    ∀ ys n, n ∈ mergeAux x k ys → n ∈ x :: xs ∨ n ∈ ys
  | [], n, h => by
    simp only [mergeAux, List.mem_cons] at h
    rcases h with h | h
    · exact Or.inl (h ▸ List.mem_cons_self)
    · rcases hk [] n h with h | h
      · exact Or.inl (List.mem_cons_of_mem _ h)
      · simp at h
  | y :: ys, n, h => by
    unfold mergeAux at h
    split at h
    · rcases List.mem_cons.mp h with h | h
      · exact Or.inl (h ▸ List.mem_cons_self)
      · rcases hk _ n h with h | h
        · exact Or.inl (List.mem_cons_of_mem _ h)
        · exact Or.inr h
    · rcases List.mem_cons.mp h with h | h
      · exact Or.inr (h ▸ List.mem_cons_self)
      · rcases mem_mergeAux x xs k hk ys n h with h | h
        · exact Or.inl h
        · exact Or.inr (List.mem_cons_of_mem _ h)

theorem mem_mergeNat : ∀ xs ys n, n ∈ mergeNat xs ys → n ∈ xs ∨ n ∈ ys
  | [], _, _, h => Or.inr h
  | x :: xs, ys, n, h => mem_mergeAux x xs (mergeNat xs) (mem_mergeNat xs) ys n h

/-- A binary tree of checked archive lines. -/
inductive JoinTree
  | leaf (a : CheckedArchiveLines)
  | node (l r : JoinTree)

def JoinTree.lines : JoinTree → CheckedArchiveLines
  | .leaf a => a
  | .node l r => CheckedArchiveLines.join l.lines r.lines

def JoinTree.merged : JoinTree → List ℕ
  | .leaf a => a.rows
  | .node l r => mergeNat l.merged r.merged

theorem JoinTree.mem_rows : ∀ (t : JoinTree) (n : ℕ), n ∈ t.merged → n ∈ t.lines.rows
  | .leaf _, _, h => h
  | .node l r, n, h => by
    show n ∈ l.lines.rows ++ r.lines.rows
    rcases mem_mergeNat _ _ n h with h | h
    · exact List.mem_append_left _ (l.mem_rows n h)
    · exact List.mem_append_right _ (r.mem_rows n h)

theorem certificate_of_cover (t : JoinTree)
    (cover : numericalLines Archive.branch1 = t.merged) :
    OriginalNumericalCertificate :=
  numericalClaims_of_forall fun _ _ hb _ _ _ hx =>
    t.lines.margin (t.mem_rows _ (cover ▸ mem_numericalLines hb)) hb hx

end BoxTrial
