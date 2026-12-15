import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.PK140K1c
import PerBoxGainProof.Gains.PK140K1b
namespace BoxTrial.TK140K1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 leaf 140K1 of archive row 140 (centre den 32, box den 16); staged required K = 0.1142 -/
def target : Box := (cutBox (⟨(3112236172733839/9007199254740992),(1603730767575407/4503599627370496),0,(4998995586381251/72057594037927936),(4998995586381251/18014398509481984),(1874623344892969/4503599627370496)⟩ : Box) 2 (12497488965953127/36028797018963968) true)
def sc : Fin 3 → ℚ := ![(1/5), (1/1), (1/1)]
def fl : ℚ := (219/10000)
def κ : ℚ := (0/1)
def τ : ℚ := (0/1)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.PK140K1c.jet BoxTrial.PK140K1b.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.PK140K1c.jet BoxTrial.PK140K1b.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.PK140K1b.valid BoxTrial.PK140K1c.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.PK140K1b.valid BoxTrial.PK140K1c.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK140K1c.jet BoxTrial.PK140K1b.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PK140K1c.jet BoxTrial.PK140K1b.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.TK140K1
