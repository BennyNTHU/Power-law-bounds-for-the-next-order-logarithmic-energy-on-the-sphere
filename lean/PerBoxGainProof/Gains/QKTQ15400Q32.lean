import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15400Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15400Q32b
namespace BoxTrial.QKTQ15400Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 quad T step on the packets of `TQ15400Q32` (archive row 15400); staged required K = 37.74 -/
def target : Box := (⟨(2436952688723937/4503599627370496),(1221452136937499/2251799813685248),(4998995586381251/576460752303423488),(4998995586381251/288230376151711744),(4296011832046387/9007199254740992),(8748242276167189/18014398509481984)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/5), (1/1), (1/1)]
def fl : ℚ := (269/100000000)
def κ : ℚ := (1/5)
def τ : ℚ := (119/500000000)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.P15400Q32c.jet BoxTrial.P15400Q32b.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.P15400Q32c.jet BoxTrial.P15400Q32b.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.P15400Q32b.valid BoxTrial.P15400Q32c.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.P15400Q32b.valid BoxTrial.P15400Q32c.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P15400Q32c.jet BoxTrial.P15400Q32b.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P15400Q32c.jet BoxTrial.P15400Q32b.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.QKTQ15400Q32
