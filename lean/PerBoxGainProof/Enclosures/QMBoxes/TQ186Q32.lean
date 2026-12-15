import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R00.P186Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R00.P186Q32b
namespace BoxTrial.TQ186Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(3112236172733839/9007199254740992),(1603730767575407/4503599627370496),(1874623344892969/9007199254740992),(4998995586381251/18014398509481984),(1874623344892969/4503599627370496),(8748242276167189/18014398509481984)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P186Q32c.jet BoxTrial.P186Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P186Q32b.valid BoxTrial.P186Q32c.valid pass
end BoxTrial.TQ186Q32
