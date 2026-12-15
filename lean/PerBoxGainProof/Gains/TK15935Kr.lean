import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.PK15935Krc
import PerBoxGainProof.Gains.PK15935Krb
namespace BoxTrial.TK15935Kr
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 leaf 15935Kr of archive row 15935 (centre den 64, box den 16); staged required K = 22.9 -/
def target : Box := (⟨(1221452136937499/2251799813685248),(2448855859026059/4503599627370496),(4998995586381251/576460752303423488),(4998995586381251/288230376151711744),(8748242276167189/18014398509481984),(2226115222060401/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/5), (1/1), (1/1)]
def fl : ℚ := (401/50000000)
def κ : ℚ := (7/20)
def τ : ℚ := (1/800000)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.PK15935Krc.jet BoxTrial.PK15935Krb.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.PK15935Krc.jet BoxTrial.PK15935Krb.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.PK15935Krb.valid BoxTrial.PK15935Krc.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.PK15935Krb.valid BoxTrial.PK15935Krc.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK15935Krc.jet BoxTrial.PK15935Krb.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK15935Krc.jet BoxTrial.PK15935Krb.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.TK15935Kr
