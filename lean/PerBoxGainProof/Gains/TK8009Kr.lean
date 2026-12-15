import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.PK8009Krc
import PerBoxGainProof.Gains.PK8009Krb
namespace BoxTrial.TK8009Kr
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 leaf 8009Kr of archive row 8009 (centre den 32, box den 16); staged required K = 4.931 -/
def target : Box := (⟨(2115567090566647/4503599627370496),(2127470260868769/4503599627370496),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984),(8748242276167189/36028797018963968),(4686558362232423/18014398509481984)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/5), (1/1), (1/1)]
def fl : ℚ := (507/1000000)
def κ : ℚ := (0/1)
def τ : ℚ := (0/1)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.PK8009Krc.jet BoxTrial.PK8009Krb.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.PK8009Krc.jet BoxTrial.PK8009Krb.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.PK8009Krb.valid BoxTrial.PK8009Krc.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.PK8009Krb.valid BoxTrial.PK8009Krc.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK8009Krc.jet BoxTrial.PK8009Krb.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK8009Krc.jet BoxTrial.PK8009Krb.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.TK8009Kr
