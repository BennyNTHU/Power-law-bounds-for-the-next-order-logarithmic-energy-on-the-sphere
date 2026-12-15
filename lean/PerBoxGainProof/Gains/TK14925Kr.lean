import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.PK14925Krc
import PerBoxGainProof.Gains.PK14925Krb
namespace BoxTrial.TK14925Kr
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 leaf 14925Kr of archive row 14925 (centre den 32, box den 16); staged required K = 10.68 -/
def target : Box := (⟨(4969130739864849/9007199254740992),(627092927634167/1125899906842624),(4998995586381251/144115188075855872),(4998995586381251/72057594037927936),(4998995586381251/18014398509481984),(1405967508669727/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/5), (1/1), (1/1)]
def fl : ℚ := (117/500000)
def κ : ℚ := (0/1)
def τ : ℚ := (0/1)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.PK14925Krc.jet BoxTrial.PK14925Krb.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.PK14925Krc.jet BoxTrial.PK14925Krb.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.PK14925Krb.valid BoxTrial.PK14925Krc.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.PK14925Krb.valid BoxTrial.PK14925Krc.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK14925Krc.jet BoxTrial.PK14925Krb.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK14925Krc.jet BoxTrial.PK14925Krb.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.TK14925Kr
