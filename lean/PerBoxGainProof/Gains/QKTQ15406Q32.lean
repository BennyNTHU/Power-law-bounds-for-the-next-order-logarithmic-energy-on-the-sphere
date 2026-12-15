import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15406Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15406Q32b
namespace BoxTrial.QKTQ15406Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 quad T step on the packets of `TQ15406Q32` (archive row 15406); staged required K = 33.88 -/
def target : Box := (⟨(1221452136937499/2251799813685248),(2448855859026059/4503599627370496),0,(4998995586381251/576460752303423488),(4296011832046387/9007199254740992),(8748242276167189/18014398509481984)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/5), (1/1), (1/1)]
def fl : ℚ := (271/50000000)
def κ : ℚ := (1/4)
def τ : ℚ := (3/2500000)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.P15406Q32c.jet BoxTrial.P15406Q32b.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.P15406Q32c.jet BoxTrial.P15406Q32b.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.P15406Q32b.valid BoxTrial.P15406Q32c.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.P15406Q32b.valid BoxTrial.P15406Q32c.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P15406Q32c.jet BoxTrial.P15406Q32b.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P15406Q32c.jet BoxTrial.P15406Q32b.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.QKTQ15406Q32
