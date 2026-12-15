import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R00.P135Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R00.P135Q32b
namespace BoxTrial.TQ135Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(6129246983050703/18014398509481984),(3112236172733839/9007199254740992),(1874623344892969/9007199254740992),(4998995586381251/18014398509481984),(8748242276167189/18014398509481984),(4998995586381251/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P135Q32c.jet BoxTrial.P135Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P135Q32b.valid BoxTrial.P135Q32c.valid pass
end BoxTrial.TQ135Q32
