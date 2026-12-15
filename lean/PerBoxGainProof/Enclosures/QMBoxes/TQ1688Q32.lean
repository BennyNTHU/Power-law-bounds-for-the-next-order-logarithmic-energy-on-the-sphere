import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.P1688Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.P1688Q32b
namespace BoxTrial.TQ1688Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(6129246983050703/18014398509481984),(3112236172733839/9007199254740992),(1874623344892969/9007199254740992),(4998995586381251/18014398509481984),(4998995586381251/9007199254740992),(165982275329065/281474976710656)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P1688Q32c.jet BoxTrial.P1688Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P1688Q32b.valid BoxTrial.P1688Q32c.valid pass
end BoxTrial.TQ1688Q32
