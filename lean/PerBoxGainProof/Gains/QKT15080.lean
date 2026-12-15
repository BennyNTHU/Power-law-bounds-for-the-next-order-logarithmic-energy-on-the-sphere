import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15080c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.T15080
namespace BoxTrial.QKT15080
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 quad T step on the packets of `T15080` (archive row 15080); staged required K = 33.69 -/
def target : Box := (⟨(2472662199630303/4503599627370496),(4969130739864849/9007199254740992),(8748242276167189/72057594037927936),(4998995586381251/36028797018963968),(1562186120744141/4503599627370496),(1718404732818555/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/5), (1/1), (2/1)]
def fl : ℚ := (169/5000000)
def κ : ℚ := (1/4)
def τ : ℚ := (29/4000000)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.P15080c.jet BoxTrial.T15080.Jb target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.P15080c.jet BoxTrial.T15080.Jb target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.T15080.vb BoxTrial.P15080c.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.T15080.vb BoxTrial.P15080c.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P15080c.jet BoxTrial.T15080.Jb target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P15080c.jet BoxTrial.T15080.Jb target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.QKT15080
