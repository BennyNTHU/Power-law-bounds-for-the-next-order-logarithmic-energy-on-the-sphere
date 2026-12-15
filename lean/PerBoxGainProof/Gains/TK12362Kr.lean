import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.PK12362Krc
import PerBoxGainProof.Gains.PK12362Krb
namespace BoxTrial.TK12362Kr
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 leaf 12362Kr of archive row 12362 (centre den 32, box den 16); staged required K = 6.039 -/
def target : Box := (⟨(8890782493142975/18014398509481984),(4469197587175731/9007199254740992),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496),(2030841956967383/9007199254740992),(8748242276167189/36028797018963968)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/10), (1/1), (1/2)]
def fl : ℚ := (207/500000)
def κ : ℚ := (0/1)
def τ : ℚ := (0/1)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.PK12362Krc.jet BoxTrial.PK12362Krb.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.PK12362Krc.jet BoxTrial.PK12362Krb.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.PK12362Krb.valid BoxTrial.PK12362Krc.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.PK12362Krb.valid BoxTrial.PK12362Krc.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK12362Krc.jet BoxTrial.PK12362Krb.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK12362Krc.jet BoxTrial.PK12362Krb.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.TK12362Kr
