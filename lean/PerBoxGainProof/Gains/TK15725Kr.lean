import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.PK15725Krc
import PerBoxGainProof.Gains.PK15725Krb
namespace BoxTrial.TK15725Kr
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 leaf 15725Kr of archive row 15725 (centre den 64, box den 16); staged required K = 5.575 -/
def target : Box := (⟨(2425049518421815/4503599627370496),(4856050621994691/9007199254740992),(4998995586381251/288230376151711744),(1874623344892969/72057594037927936),(8748242276167189/18014398509481984),(2226115222060401/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/10), (1/1), (1/1)]
def fl : ℚ := (423/100000000)
def κ : ℚ := (0/1)
def τ : ℚ := (0/1)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.PK15725Krc.jet BoxTrial.PK15725Krb.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.PK15725Krc.jet BoxTrial.PK15725Krb.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.PK15725Krb.valid BoxTrial.PK15725Krc.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.PK15725Krb.valid BoxTrial.PK15725Krc.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK15725Krc.jet BoxTrial.PK15725Krb.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK15725Krc.jet BoxTrial.PK15725Krb.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.TK15725Kr
