import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10749c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10749
namespace BoxTrial.QKT10749
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 quad T step on the packets of `T10749` (archive row 10749); staged required K = 27.39 -/
def target : Box := (⟨(588407624152271/1125899906842624),(1182766833455603/2251799813685248),0,(4998995586381251/288230376151711744),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/5), (1/1), (1/1)]
def fl : ℚ := (183/5000000)
def κ : ℚ := (3/10)
def τ : ℚ := (677/100000000)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.P10749c.jet BoxTrial.T10749.Jb target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.P10749c.jet BoxTrial.T10749.Jb target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.T10749.vb BoxTrial.P10749c.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.T10749.vb BoxTrial.P10749c.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P10749c.jet BoxTrial.T10749.Jb target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P10749c.jet BoxTrial.T10749.Jb target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.QKT10749
