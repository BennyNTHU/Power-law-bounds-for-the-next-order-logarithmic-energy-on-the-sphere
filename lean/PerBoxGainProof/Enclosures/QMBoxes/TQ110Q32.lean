import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R00.P110Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R00.P110Q32b
namespace BoxTrial.TQ110Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(47140793911201/140737488355328),(3112236172733839/9007199254740992),(4998995586381251/72057594037927936),(4998995586381251/36028797018963968),(8748242276167189/18014398509481984),(4998995586381251/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P110Q32c.jet BoxTrial.P110Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P110Q32b.valid BoxTrial.P110Q32c.valid pass
end BoxTrial.TQ110Q32
