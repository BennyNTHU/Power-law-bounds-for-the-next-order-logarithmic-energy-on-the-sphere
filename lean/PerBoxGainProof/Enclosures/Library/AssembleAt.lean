import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.Library.Assemble
import PartitionPackets

/-!
# Assembly of the per-box floor statement (K4, 2026-12-10)

Threshold-parameterised copies of Chandler's `PartialRegion` / `packetRegion` / `CheckedArchiveLines`
(`sector-replay/PartialRegions.lean`, `PartitionPackets.lean`, `CheckedArchiveLines.lean`) and of box-trial's
`certificate_of_lines` (`lib/Assemble.lean`), for a floor function `F : ℕ → Box → ℚ` on archive lines
(intended: `F = floorOfK 4000`, Smale7 `Paper2.PerBoxGain.floorOfK`).

* `PartialRegionAt F` : accepted archive lines carry `BoxMarginAt b (F n b)`.
* `packetRegionAt` : like `packetRegion`, from proved boxes `BoxMarginAt (boxes k) (fl k)` at their OWN floors
  `fl k`; the routing check `packetArchiveCheckAt` tests, at every routed archive leaf `(n, b)`,
  `subbox b (boxes k)` AND `F n b ≤ fl k` (so no monotonicity of `F` is needed and any table `F` works).
* `checkedVRegionAt` : Chandler's 85 `checkedVRegion` rows (`selectedAction`, floor `10⁻⁶`), with the leaf check
  `floorCheck selectedValueRegion F (1/1000000)`.
* `CheckedArchiveLinesAt F`, `.join`, `.allMarginsAt` : as `CheckedArchiveLines` (same `complete` proof obligation).
* `perBox_of_lines` : `numericalClaims (fun n b => ∀ d m w, b.Contains d m w → F n b ≤ finiteAction d m w)`
  `Archive.branch1` — for `F = floorOfK 4000` this is Smale7's `PerBoxFloorStatement (floorOfK 4000)`.
* `certificate_of_linesAt` : H1 (`OriginalNumericalCertificate`) when `F > 10⁻¹⁰` everywhere (`floorOfK_gt`).
* `boxNeedQ_mono`, `floorOfK_mono` : the floors are monotone under `subbox` (for non-empty d-ranges).
-/

namespace BoxTrial
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile

/-- A checked part of the archive whose lines carry the floors `F n b`. -/
structure PartialRegionAt (F : ℕ → Box → ℚ) where
  accepts : ℕ → Bool
  margin : ∀ {n : ℕ} {b : Box}, accepts n = true → Archive.branch1.HasNumeric n b → BoxMarginAt b (F n b)

def PartialRegionAt.join {F : ℕ → Box → ℚ} (a b : PartialRegionAt F) : PartialRegionAt F where
  accepts n := a.accepts n || b.accepts n
  margin := by
    intro n box hs hb
    cases h : a.accepts n with
    | true => exact a.margin h hb
    | false => exact b.margin (by simpa [h] using hs) hb

/-- Routing check of a family of proved boxes with their own floors `fl`: every routed archive leaf lies in its
box and its required floor `F n b` is at most the box's proved floor. -/
def packetArchiveCheckAt {N : ℕ} (select : ℕ → Option (Fin N)) (boxes : Fin N → Box) (fl : Fin N → ℚ)
    (F : ℕ → Box → ℚ) : Tree → Bool
  | .numeric n b =>
    match select n with
    | none => true
    | some k => subbox b (boxes k) && decide (F n b ≤ fl k)
  | .excluded | .localRef => true
  | .split _ _ l r => packetArchiveCheckAt select boxes fl F l && packetArchiveCheckAt select boxes fl F r

theorem packetArchiveAt_mem {N : ℕ} {select : ℕ → Option (Fin N)} {boxes : Fin N → Box} {fl : Fin N → ℚ}
    {F : ℕ → Box → ℚ} {t : Tree} (hc : packetArchiveCheckAt select boxes fl F t = true) {n : ℕ} {b : Box}
    (h : t.HasNumeric n b) {k : Fin N} (hk : select n = some k) :
    subbox b (boxes k) = true ∧ F n b ≤ fl k := by
  induction h with
  | here =>
    simp only [packetArchiveCheckAt, hk, Bool.and_eq_true, decide_eq_true_eq] at hc
    exact hc
  | left h ih => exact ih (Bool.and_eq_true_iff.mp hc).1 hk
  | right h ih => exact ih (Bool.and_eq_true_iff.mp hc).2 hk

def packetRegionAt {N : ℕ} {boxes : Fin N → Box} {fl : Fin N → ℚ} {select : ℕ → Option (Fin N)}
    {F : ℕ → Box → ℚ} (routed : packetArchiveCheckAt select boxes fl F Archive.branch1 = true)
    (margins : ∀ k, BoxMarginAt (boxes k) (fl k)) : PartialRegionAt F where
  accepts n := (select n).isSome
  margin := by
    intro n b hs hb
    cases h : select n with
    | none => simp [h] at hs
    | some k =>
      obtain ⟨hsub, hle⟩ := packetArchiveAt_mem routed hb h
      intro d m w hx
      exact (Rat.cast_le.mpr hle).trans (margins k (subbox_mem hsub hx))

/-- Leaf check: every leaf accepted by `acc` has `F n b ≤ c`. -/
def floorCheck (acc : ℕ → Bool) (F : ℕ → Box → ℚ) (c : ℚ) : Tree → Bool
  | .numeric n b => !(acc n) || decide (F n b ≤ c)
  | .excluded | .localRef => true
  | .split _ _ l r => floorCheck acc F c l && floorCheck acc F c r

theorem floorCheck_mem {acc : ℕ → Bool} {F : ℕ → Box → ℚ} {c : ℚ} {t : Tree}
    (hc : floorCheck acc F c t = true) {n : ℕ} {b : Box} (h : t.HasNumeric n b) (ha : acc n = true) :
    F n b ≤ c := by
  induction h with
  | here => simpa [floorCheck, ha] using hc
  | left h ih => exact ih (Bool.and_eq_true_iff.mp hc).1 ha
  | right h ih => exact ih (Bool.and_eq_true_iff.mp hc).2 ha

/-- Chandler's `checkedVRegion` (archived value programs, floor `10⁻⁶` by `selectedAction`). -/
def checkedVRegionAt {F : ℕ → Box → ℚ}
    (hF : floorCheck selectedValueRegion F (1/1000000) Archive.branch1 = true) : PartialRegionAt F where
  accepts := selectedValueRegion
  margin := by
    intro n b hs hb d m w hx
    have hle : ((F n b : ℚ) : ℝ) ≤ (((1:ℚ)/1000000 : ℚ) : ℝ) := Rat.cast_le.mpr (floorCheck_mem hF hb hs)
    have e : (((1:ℚ)/1000000 : ℚ) : ℝ) = 1/1000000 := by push_cast; ring
    rw [e] at hle
    exact hle.trans (selectedAction hs hb ![d, m, w] hx)

/-- A list of archive lines with routing proofs, per-line floors `F`. -/
structure CheckedArchiveLinesAt (F : ℕ → Box → ℚ) where
  region : PartialRegionAt F
  rows : List ℕ
  routed : ∀ n ∈ rows, region.accepts n = true

def CheckedArchiveLinesAt.join {F : ℕ → Box → ℚ} (a b : CheckedArchiveLinesAt F) : CheckedArchiveLinesAt F where
  region := a.region.join b.region
  rows := a.rows ++ b.rows
  routed := by
    intro n hn
    apply Bool.or_eq_true_iff.mpr
    rcases List.mem_append.mp hn with h | h
    · exact Or.inl (a.routed n h)
    · exact Or.inr (b.routed n h)

theorem CheckedArchiveLinesAt.allMarginsAt {F : ℕ → Box → ℚ} (a : CheckedArchiveLinesAt F)
    (complete : numericalLines Archive.branch1 = a.rows.mergeSort (· ≤ ·))
    {n : ℕ} {b : Box} (hb : Archive.branch1.HasNumeric n b) : BoxMarginAt b (F n b) := by
  have h := mem_numericalLines hb
  rw [complete] at h
  intro d m w hx
  exact a.region.margin (a.routed n (by simpa using h)) hb hx

/-- The per-box floor statement (= Smale7 `PerBoxFloorStatement F`). -/
theorem perBox_of_lines {F : ℕ → Box → ℚ} (a : CheckedArchiveLinesAt F)
    (complete : numericalLines Archive.branch1 = a.rows.mergeSort (· ≤ ·)) :
    numericalClaims (fun n b => ∀ d m w : ℝ, b.Contains d m w → ((F n b : ℚ) : ℝ) ≤ latticeModel.finiteAction d m w)
      Archive.branch1 :=
  numericalClaims_of_forall fun _ _ hb _ _ _ hx => a.allMarginsAt complete hb hx

theorem certificate_of_linesAt {F : ℕ → Box → ℚ} (a : CheckedArchiveLinesAt F)
    (complete : numericalLines Archive.branch1 = a.rows.mergeSort (· ≤ ·))
    (hpos : ∀ n b, (1:ℚ)/10000000000 < F n b) : OriginalNumericalCertificate :=
  numericalClaims_of_forall fun _ _ hb _ _ _ hx => boxMargin_of_at (a.allMarginsAt complete hb) (hpos _ _) hx

theorem floorOfK_gt (K : ℚ) (n : ℕ) (b : Box) : (1 : ℚ) / 10000000000 < floorOfK K n b :=
  lt_of_lt_of_le (by norm_num) (le_max_left _ _)

theorem sq_le_max_q {x lo hi c : ℚ} (h1 : lo ≤ x) (h2 : x ≤ hi) :
    (x - c) ^ 2 ≤ max ((lo - c) ^ 2) ((hi - c) ^ 2) := by
  rcases le_total x c with h | h
  · exact le_max_of_le_left (by nlinarith)
  · exact le_max_of_le_right (by nlinarith)

theorem maxSqQ_mono {b B : Box} (hsub : subbox b B = true) (hne : b.dl ≤ b.dh) : maxSqQ b ≤ maxSqQ B := by
  obtain ⟨h1, h2, -⟩ := of_decide_eq_true hsub
  have hl1 : B.dl ≤ b.dl := h1
  have hh1 : b.dh ≤ B.dh := h2
  have lo1 : b.dl ≤ B.dh := hne.trans hh1
  have hi1 : B.dl ≤ b.dh := hl1.trans hne
  unfold maxSqQ
  have a1 := sq_le_max_q (c := 5372/10000) hl1 lo1
  have a2 := sq_le_max_q (c := 5373/10000) hl1 lo1
  have b1 := sq_le_max_q (c := 5372/10000) hi1 hh1
  have b2 := sq_le_max_q (c := 5373/10000) hi1 hh1
  refine max_le (max_le ?_ ?_) (max_le ?_ ?_)
  · exact a1.trans (max_le (le_max_of_le_left (le_max_left _ _)) (le_max_of_le_right (le_max_left _ _)))
  · exact a2.trans (max_le (le_max_of_le_left (le_max_right _ _)) (le_max_of_le_right (le_max_right _ _)))
  · exact b1.trans (max_le (le_max_of_le_left (le_max_left _ _)) (le_max_of_le_right (le_max_left _ _)))
  · exact b2.trans (max_le (le_max_of_le_left (le_max_right _ _)) (le_max_of_le_right (le_max_right _ _)))

theorem boxNeedQ_mono {b B : Box} (hsub : subbox b B = true) (hne : b.dl ≤ b.dh) : boxNeedQ b ≤ boxNeedQ B := by
  unfold boxNeedQ
  exact min_le_min (mul_le_mul_of_nonneg_left (maxSqQ_mono hsub hne) (by norm_num)) le_rfl

theorem floorOfK_mono {K : ℚ} (hK : 0 < K) (n n' : ℕ) {b B : Box} (hsub : subbox b B = true) (hne : b.dl ≤ b.dh) :
    floorOfK K n b ≤ floorOfK K n' B := by
  have h : boxNeedQ b / K ≤ boxNeedQ B / K := div_le_div_of_nonneg_right (boxNeedQ_mono hsub hne) hK.le
  unfold floorOfK
  generalize (1:ℚ) / 10000000000 + 1 / 100000000000000000 = c
  generalize (19:ℚ) / 10 ^ 14 = e
  exact max_le_max_left _ (by linarith)

end BoxTrial
