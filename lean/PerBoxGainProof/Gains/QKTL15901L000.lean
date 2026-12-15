import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15901L000c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15901L000b
namespace BoxTrial.QKTL15901L000
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 quad T step on the packets of `TL15901L000` (archive row 15901); staged required K = 17.34 -/
def target : Box := (cutBox (cutBox (cutBox (⟨(2420585829558519/4503599627370496),(4844147451692569/9007199254740992),0,(4998995586381251/2305843009213693952),(4686558362232423/9007199254740992),(1176521422185431/2251799813685248)⟩ : Box) 0 (1210664888851201/2251799813685248) false) 1 (4998995586381251/4611686018427387904) false) 2 (2348161012743537/4503599627370496) false)
def sc : Fin 3 → ℚ := ![(1/20), (1/1), (1/2)]
def fl : ℚ := (239/10000000000)
def κ : ℚ := (2/5)
def τ : ℚ := (-359/500000000000)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.P15901L000c.jet BoxTrial.P15901L000b.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.P15901L000c.jet BoxTrial.P15901L000b.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.P15901L000b.valid BoxTrial.P15901L000c.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.P15901L000b.valid BoxTrial.P15901L000c.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P15901L000c.jet BoxTrial.P15901L000b.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P15901L000c.jet BoxTrial.P15901L000b.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.QKTL15901L000
