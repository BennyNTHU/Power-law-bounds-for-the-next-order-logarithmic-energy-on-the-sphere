import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.P2483Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.P2483Q32b
namespace BoxTrial.TQ2483Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(6129246983050703/18014398509481984),(3112236172733839/9007199254740992),(4998995586381251/18014398509481984),(1562186120744141/4503599627370496),(4998995586381251/9007199254740992),(165982275329065/281474976710656)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P2483Q32c.jet BoxTrial.P2483Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P2483Q32b.valid BoxTrial.P2483Q32c.valid pass
end BoxTrial.TQ2483Q32
