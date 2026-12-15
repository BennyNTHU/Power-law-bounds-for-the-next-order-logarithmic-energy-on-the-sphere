import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.PK13740Krc
import PerBoxGainProof.Gains.PK13740Krb
namespace BoxTrial.TK13740Kr
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 leaf 13740Kr of archive row 13740 (centre den 32, box den 16); staged required K = 18.28 -/
def target : Box := (⟨(291228019500605/562949953421312),(1170863663153481/2251799813685248),0,(4998995586381251/288230376151711744),(2577607099227833/4503599627370496),(165982275329065/281474976710656)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/5), (1/1), (1/1)]
def fl : ℚ := (113/1000000)
def κ : ℚ := (2/5)
def τ : ℚ := (617/100000000)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.PK13740Krc.jet BoxTrial.PK13740Krb.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.PK13740Krc.jet BoxTrial.PK13740Krb.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.PK13740Krb.valid BoxTrial.PK13740Krc.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.PK13740Krb.valid BoxTrial.PK13740Krc.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK13740Krc.jet BoxTrial.PK13740Krb.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK13740Krc.jet BoxTrial.PK13740Krb.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.TK13740Kr
