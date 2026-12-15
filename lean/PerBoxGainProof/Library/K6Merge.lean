import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.Library.AssembleMerge

/-!
# K6 final join without `List.mergeSort` (2026-12-14)

`perBoxGain_of_lines` asks for `numericalLines Archive.branch1 = a.rows.mergeSort (· ≤ ·)`. `List.mergeSort` is
defined by well-founded recursion, so `decide +kernel` cannot reduce that equation. As in `AssembleMerge.lean`
(A2 final join of H1), the rows of a binary tree of `CheckedArchiveLinesG K` are merged by the structurally
recursive `BoxTrial.mergeNat`, and the archive lines are compared with that list. Same conclusion as
`perBoxGain_of_lines`.
-/

namespace BoxTrial.K6
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile BoxTrial

/-- A binary tree of checked gain lines. -/
inductive JoinTreeG (K : ℝ)
  | leaf (a : CheckedArchiveLinesG K)
  | node (l r : JoinTreeG K)

def JoinTreeG.lines {K : ℝ} : JoinTreeG K → CheckedArchiveLinesG K
  | .leaf a => a
  | .node l r => CheckedArchiveLinesG.join l.lines r.lines

def JoinTreeG.merged {K : ℝ} : JoinTreeG K → List ℕ
  | .leaf a => a.rows
  | .node l r => mergeNat l.merged r.merged

theorem JoinTreeG.mem_rows {K : ℝ} : ∀ (t : JoinTreeG K) (n : ℕ), n ∈ t.merged → n ∈ t.lines.rows
  | .leaf _, _, h => h
  | .node l r, n, h => by
    show n ∈ l.lines.rows ++ r.lines.rows
    rcases mem_mergeNat _ _ n h with h | h
    · exact List.mem_append_left _ (l.mem_rows n h)
    · exact List.mem_append_right _ (r.mem_rows n h)

/-- **Per-box gain statement** from a tree of gain lines covering the archive. -/
theorem perBoxGain_of_cover {K : ℝ} (t : JoinTreeG K)
    (cover : numericalLines Archive.branch1 = t.merged) :
    numericalClaims (fun _ b => GainClaim K b) Archive.branch1 :=
  numericalClaims_of_forall fun _ _ hb =>
    t.lines.region.margin (t.lines.routed _ (t.mem_rows _ (cover ▸ mem_numericalLines hb))) hb

end BoxTrial.K6
