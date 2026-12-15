import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15845L110c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15845L110b
namespace BoxTrial.QKTL15845L110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 quad T step on the packets of `TL15845L110` (archive row 15845); staged required K = 15.41 -/
def target : Box := (cutBox (cutBox (cutBox (⟨(1209548966635377/2251799813685248),(2419469907342695/4503599627370496),0,(4998995586381251/4611686018427387904),(2355483760184525/4503599627370496),(4715849351996375/9007199254740992)⟩ : Box) 0 (4838567840613449/9007199254740992) true) 1 (4998995586381251/18446744073709551616) true) 1 (4998995586381251/9223372036854775808) false)
def sc : Fin 3 → ℚ := ![(1/40), (1/1), (1/2)]
def fl : ℚ := (139/100000000000)
def κ : ℚ := (9/20)
def τ : ℚ := (-219/5000000000000)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.P15845L110c.jet BoxTrial.P15845L110b.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.P15845L110c.jet BoxTrial.P15845L110b.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.P15845L110b.valid BoxTrial.P15845L110c.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.P15845L110b.valid BoxTrial.P15845L110c.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P15845L110c.jet BoxTrial.P15845L110b.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P15845L110c.jet BoxTrial.P15845L110b.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.QKTL15845L110
