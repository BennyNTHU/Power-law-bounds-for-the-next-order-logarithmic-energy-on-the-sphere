import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11396Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11396Q32b
namespace BoxTrial.QKTQ11396Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 quad T step on the packets of `TQ11396Q32` (archive row 11396); staged required K = 36.41 -/
def target : Box := (⟨(2410170555544163/4503599627370496),(4826292696239387/9007199254740992),(1874623344892969/72057594037927936),(4998995586381251/144115188075855872),(4530339750158009/9007199254740992),(288028066012201/562949953421312)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/10), (1/1), (1/1)]
def fl : ℚ := (81/200000000)
def κ : ℚ := (1/5)
def τ : ℚ := (101/5000000000)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.P11396Q32c.jet BoxTrial.P11396Q32b.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.P11396Q32c.jet BoxTrial.P11396Q32b.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.P11396Q32b.valid BoxTrial.P11396Q32c.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.P11396Q32b.valid BoxTrial.P11396Q32c.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P11396Q32c.jet BoxTrial.P11396Q32b.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P11396Q32c.jet BoxTrial.P11396Q32b.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.QKTQ11396Q32
