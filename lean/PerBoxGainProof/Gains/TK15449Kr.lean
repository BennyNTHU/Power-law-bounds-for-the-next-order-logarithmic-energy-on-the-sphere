import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.PK15449Krc
import PerBoxGainProof.Gains.PK15449Krb
namespace BoxTrial.TK15449Kr
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 leaf 15449Kr of archive row 15449 (centre den 32, box den 16); staged required K = 28.8 -/
def target : Box := (⟨(76712732630535/140737488355328),(2460759029328181/4503599627370496),0,(4998995586381251/288230376151711744),(1054475631502295/2251799813685248),(4296011832046387/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/10), (1/1), (1/2)]
def fl : ℚ := (73/5000000)
def κ : ℚ := (1/4)
def τ : ℚ := (139/250000000)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.PK15449Krc.jet BoxTrial.PK15449Krb.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.PK15449Krc.jet BoxTrial.PK15449Krb.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.PK15449Krb.valid BoxTrial.PK15449Krc.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.PK15449Krb.valid BoxTrial.PK15449Krc.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK15449Krc.jet BoxTrial.PK15449Krb.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK15449Krc.jet BoxTrial.PK15449Krb.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.TK15449Kr
