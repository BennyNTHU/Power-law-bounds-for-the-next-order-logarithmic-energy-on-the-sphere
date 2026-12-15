import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.PK10920Krc
import PerBoxGainProof.Gains.PK10920Krb
namespace BoxTrial.TK10920Kr
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 leaf 10920Kr of archive row 10920 (centre den 32, box den 16); staged required K = 15.41 -/
def target : Box := (⟨(1170863663153481/2251799813685248),(588407624152271/1125899906842624),(1874623344892969/36028797018963968),(4998995586381251/72057594037927936),(4686558362232423/9007199254740992),(4842776974306837/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/40), (1/1), (1/2)]
def fl : ℚ := (123/1250000)
def κ : ℚ := (9/20)
def τ : ℚ := (-77/50000000)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.PK10920Krc.jet BoxTrial.PK10920Krb.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.PK10920Krc.jet BoxTrial.PK10920Krb.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.PK10920Krb.valid BoxTrial.PK10920Krc.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.PK10920Krb.valid BoxTrial.PK10920Krc.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK10920Krc.jet BoxTrial.PK10920Krb.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK10920Krc.jet BoxTrial.PK10920Krb.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.TK10920Kr
