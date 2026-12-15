import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11007c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11007
namespace BoxTrial.QKT11007
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 quad T step on the packets of `T11007` (archive row 11007); staged required K = 33.11 -/
def target : Box := (⟨(1182766833455603/2251799813685248),(148589802325833/281474976710656),0,(4998995586381251/288230376151711744),(2030841956967383/4503599627370496),(1054475631502295/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/5), (1/1), (1/1)]
def fl : ℚ := (23/1250000)
def κ : ℚ := (1/4)
def τ : ℚ := (89/25000000)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.P11007c.jet BoxTrial.T11007.Jb target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.P11007c.jet BoxTrial.T11007.Jb target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.T11007.vb BoxTrial.P11007c.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.T11007.vb BoxTrial.P11007c.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P11007c.jet BoxTrial.T11007.Jb target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P11007c.jet BoxTrial.T11007.Jb target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.QKT11007
