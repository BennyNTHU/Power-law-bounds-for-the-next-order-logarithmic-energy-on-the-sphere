import PerBoxGainProof.Library.GainK6
import PerBoxGainProof.Enclosures.Library.AssembleAt

/-!
# K6 (K = 40): gain claims from floors, joins, and the assembly of `PerBoxGainStatement 40` (2026-12-10)

Box-trial side of Smale7 `Paper2.QuadGain` (definitions copied verbatim in `GainK6.lean`).
* `quadClaim_of_at`, `gainClaim_of_at` : a per-box floor `BoxMarginAt b t` (K4) gives `QuadClaim t 0 0 b` and, when
  the floor branch of `leafOK` holds, `GainClaim K b`.
* `gainClaim_join` (cutBox halves), `gainClaim_of_cover` (verbatim Smale7), `gainClaim_sub` (sub-boxes).
* `PartialRegionG K`, `packetRegionG` (Chandler's `packetArchiveCheck`: subbox routing suffices because
  `GainClaim` is pointwise), `CheckedArchiveLinesG K` (+ `.join`), `perBoxGain_of_lines` : on every numerical leaf
  of `Archive.branch1`, `GainClaim K b` (= Smale7 `PerBoxGainStatement K`).
-/

namespace BoxTrial.K6
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile BoxTrial

theorem gainClaim_of_cover {K : ℝ} {b b₁ b₂ : Box}
    (hc : ∀ d m w : ℝ, b.Contains d m w → b₁.Contains d m w ∨ b₂.Contains d m w)
    (h₁ : GainClaim K b₁) (h₂ : GainClaim K b₂) : GainClaim K b := by
  intro d m w hx
  rcases hc d m w hx with h | h
  · exact h₁ d m w h
  · exact h₂ d m w h

/-- Join over the two `cutBox` halves (the tree shape of tleaf / E3 / K6 pieces). -/
theorem gainClaim_join {K : ℝ} {b : Box} (a : Fin 3) (c : ℚ)
    (hl : GainClaim K (cutBox b a c false)) (hr : GainClaim K (cutBox b a c true)) : GainClaim K b :=
  gainClaim_of_cover (fun _ _ _ hx => contains_cut a c hx) hl hr

theorem gainClaim_sub {K : ℝ} {b B : Box} (h : GainClaim K B) (hs : subbox b B = true) : GainClaim K b :=
  fun _ _ _ hx => h _ _ _ (subbox_mem hs hx)

theorem quadClaim_of_at {b : Box} {t : ℚ} (h : BoxMarginAt b t) (ht : 0 ≤ t) : QuadClaim t 0 0 b := by
  intro d m w hx
  have h1 := h hx
  have h0 : (0 : ℝ) ≤ (t : ℝ) := by exact_mod_cast ht
  refine ⟨h1, ?_⟩
  push_cast
  linarith

theorem boxNeedDQ_nonneg (b : Box) : 0 ≤ boxNeedDQ b := by
  unfold boxNeedDQ maxSqDQ
  exact le_min (mul_nonneg (by norm_num) (le_max_of_le_left (le_max_of_le_left (sq_nonneg _)))) (by norm_num)

/-- **Floor ⇒ gain** (floor branch of `leafOK`, κ = τ = 0). -/
theorem gainClaim_of_at {K t : ℚ} {b : Box} (hK : 0 < K) (h : BoxMarginAt b t)
    (hok : leafOK t 0 0 K b = true) : GainClaim K b := by
  have ht : 0 ≤ t := by
    unfold leafOK at hok
    rcases Bool.or_eq_true_iff.mp hok with h2 | h2
    · have h3 := of_decide_eq_true h2
      have h0 := boxNeedDQ_nonneg b
      by_contra hneg
      push Not at hneg
      have : K * (t - 19 / 10 ^ 14) < 0 := mul_neg_of_pos_of_neg hK (by linarith)
      linarith
    · exact absurd (of_decide_eq_true h2).1 (lt_irrefl 0)
  exact gainClaim_of_quad hK.le (quadClaim_of_at h ht) hok

/-! ## Assembly of `PerBoxGainStatement K` -/

structure PartialRegionG (K : ℝ) where
  accepts : ℕ → Bool
  margin : ∀ {n : ℕ} {b : Box}, accepts n = true → Archive.branch1.HasNumeric n b → GainClaim K b

def PartialRegionG.join {K : ℝ} (a b : PartialRegionG K) : PartialRegionG K where
  accepts n := a.accepts n || b.accepts n
  margin := by
    intro n box hs hb
    cases h : a.accepts n with
    | true => exact a.margin h hb
    | false => exact b.margin (by simpa [h] using hs) hb

/-- Proved boxes with gain claims; Chandler's routing check (`subbox`) suffices. -/
def packetRegionG {K : ℝ} {N : ℕ} {boxes : Fin N → Box} {select : ℕ → Option (Fin N)}
    (routed : packetArchiveCheck select boxes Archive.branch1 = true)
    (gains : ∀ k, GainClaim K (boxes k)) : PartialRegionG K where
  accepts n := (select n).isSome
  margin := by
    intro n b hs hb d m w hx
    cases h : select n with
    | none => simp [h] at hs
    | some k => exact gains k d m w (packetArchive_mem routed hb h hx)

structure CheckedArchiveLinesG (K : ℝ) where
  region : PartialRegionG K
  rows : List ℕ
  routed : ∀ n ∈ rows, region.accepts n = true

def CheckedArchiveLinesG.join {K : ℝ} (a b : CheckedArchiveLinesG K) : CheckedArchiveLinesG K where
  region := a.region.join b.region
  rows := a.rows ++ b.rows
  routed := by
    intro n hn
    apply Bool.or_eq_true_iff.mpr
    rcases List.mem_append.mp hn with h | h
    · exact Or.inl (a.routed n h)
    · exact Or.inr (b.routed n h)

theorem CheckedArchiveLinesG.allGains {K : ℝ} (a : CheckedArchiveLinesG K)
    (complete : numericalLines Archive.branch1 = a.rows.mergeSort (· ≤ ·))
    {n : ℕ} {b : Box} (hb : Archive.branch1.HasNumeric n b) : GainClaim K b := by
  have h := mem_numericalLines hb
  rw [complete] at h
  exact a.region.margin (a.routed n (by simpa using h)) hb

/-- **Per-box gain statement** (= Smale7 `QuadGain.PerBoxGainStatement K`). -/
theorem perBoxGain_of_lines {K : ℝ} (a : CheckedArchiveLinesG K)
    (complete : numericalLines Archive.branch1 = a.rows.mergeSort (· ≤ ·)) :
    numericalClaims (fun _ b => GainClaim K b) Archive.branch1 :=
  numericalClaims_of_forall fun _ _ hb => a.allGains complete hb

end BoxTrial.K6
