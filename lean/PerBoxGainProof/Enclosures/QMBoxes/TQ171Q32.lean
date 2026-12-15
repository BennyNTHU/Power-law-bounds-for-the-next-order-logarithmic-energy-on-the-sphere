import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R00.P171Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R00.P171Q32b
namespace BoxTrial.TQ171Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(3112236172733839/9007199254740992),(1603730767575407/4503599627370496),(4998995586381251/36028797018963968),(1874623344892969/9007199254740992),(1562186120744141/4503599627370496),(1874623344892969/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P171Q32c.jet BoxTrial.P171Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P171Q32b.valid BoxTrial.P171Q32c.valid pass
end BoxTrial.TQ171Q32
