import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15734Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15734Q32b
namespace BoxTrial.QKTQ15734Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 quad T step on the packets of `TQ15734Q32` (archive row 15734); staged required K = 24.73 -/
def target : Box := (⟨(607750275893219/1125899906842624),(2436952688723937/4503599627370496),(1874623344892969/72057594037927936),(4998995586381251/144115188075855872),(8748242276167189/18014398509481984),(2226115222060401/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/5), (1/1), (1/1)]
def fl : ℚ := (263/100000000)
def κ : ℚ := (3/10)
def τ : ℚ := (23/125000000)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.P15734Q32c.jet BoxTrial.P15734Q32b.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.P15734Q32c.jet BoxTrial.P15734Q32b.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.P15734Q32b.valid BoxTrial.P15734Q32c.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.P15734Q32b.valid BoxTrial.P15734Q32c.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P15734Q32c.jet BoxTrial.P15734Q32b.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P15734Q32c.jet BoxTrial.P15734Q32b.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.QKTQ15734Q32
