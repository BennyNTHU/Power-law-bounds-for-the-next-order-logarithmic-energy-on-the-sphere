import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.PK10750Krc
import PerBoxGainProof.Gains.PK10750Krb
namespace BoxTrial.TK10750Kr
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 leaf 10750Kr of archive row 10750 (centre den 32, box den 16); staged required K = 12.64 -/
def target : Box := (⟨(588407624152271/1125899906842624),(1182766833455603/2251799813685248),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/5), (1/1), (1/1)]
def fl : ℚ := (59/500000)
def κ : ℚ := (0/1)
def τ : ℚ := (0/1)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.PK10750Krc.jet BoxTrial.PK10750Krb.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.PK10750Krc.jet BoxTrial.PK10750Krb.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.PK10750Krb.valid BoxTrial.PK10750Krc.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.PK10750Krb.valid BoxTrial.PK10750Krc.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK10750Krc.jet BoxTrial.PK10750Krb.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK10750Krc.jet BoxTrial.PK10750Krb.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.TK10750Kr
