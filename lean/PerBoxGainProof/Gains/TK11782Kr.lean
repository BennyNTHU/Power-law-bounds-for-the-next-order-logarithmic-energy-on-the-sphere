import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.PK11782Krc
import PerBoxGainProof.Gains.PK11782Krb
namespace BoxTrial.TK11782Kr
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 leaf 11782Kr of archive row 11782 (centre den 32, box den 16); staged required K = 5.677 -/
def target : Box := (⟨(1170863663153481/2251799813685248),(588407624152271/1125899906842624),(4998995586381251/36028797018963968),(1405967508669727/9007199254740992),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/5), (1/1), (2/1)]
def fl : ℚ := (183/500000)
def κ : ℚ := (0/1)
def τ : ℚ := (0/1)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.PK11782Krc.jet BoxTrial.PK11782Krb.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.PK11782Krc.jet BoxTrial.PK11782Krb.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.PK11782Krb.valid BoxTrial.PK11782Krc.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.PK11782Krb.valid BoxTrial.PK11782Krc.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK11782Krc.jet BoxTrial.PK11782Krb.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK11782Krc.jet BoxTrial.PK11782Krb.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.TK11782Kr
