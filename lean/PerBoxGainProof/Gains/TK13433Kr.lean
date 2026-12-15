import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.PK13433Krc
import PerBoxGainProof.Gains.PK13433Krb
namespace BoxTrial.TK13433Kr
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 leaf 13433Kr of archive row 13433 (centre den 32, box den 16); staged required K = 2.049 -/
def target : Box := (⟨(1105396226491811/2251799813685248),(8890782493142975/18014398509481984),(4998995586381251/72057594037927936),(1874623344892969/18014398509481984),(4998995586381251/9007199254740992),(165982275329065/281474976710656)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/20), (1/1), (1/1)]
def fl : ℚ := (61/50000)
def κ : ℚ := (0/1)
def τ : ℚ := (0/1)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.PK13433Krc.jet BoxTrial.PK13433Krb.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.PK13433Krc.jet BoxTrial.PK13433Krb.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.PK13433Krb.valid BoxTrial.PK13433Krc.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.PK13433Krb.valid BoxTrial.PK13433Krc.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK13433Krc.jet BoxTrial.PK13433Krb.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK13433Krc.jet BoxTrial.PK13433Krb.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.TK13433Kr
