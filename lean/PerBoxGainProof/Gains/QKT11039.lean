import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11039c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11039
namespace BoxTrial.QKT11039
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 quad T step on the packets of `T11039` (archive row 11039); staged required K = 24.01 -/
def target : Box := (⟨(1194670003757725/2251799813685248),(600310794454393/1125899906842624),0,(4998995586381251/288230376151711744),(1874623344892969/4503599627370496),(111/256)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/5), (1/1), (1/1)]
def fl : ℚ := (243/50000000)
def κ : ℚ := (3/10)
def τ : ℚ := (187/1000000000)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.P11039c.jet BoxTrial.T11039.Jb target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.P11039c.jet BoxTrial.T11039.Jb target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.T11039.vb BoxTrial.P11039c.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.T11039.vb BoxTrial.P11039c.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P11039c.jet BoxTrial.T11039.Jb target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P11039c.jet BoxTrial.T11039.Jb target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.QKT11039
