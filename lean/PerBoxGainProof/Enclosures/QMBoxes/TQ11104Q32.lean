import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11104Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11104Q32b
namespace BoxTrial.TQ11104Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2407194762968633/4503599627370496),(4826292696239387/9007199254740992),(4998995586381251/576460752303423488),(4998995586381251/288230376151711744),(4296011832046387/9007199254740992),(8748242276167189/18014398509481984)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11104Q32c.jet BoxTrial.P11104Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11104Q32b.valid BoxTrial.P11104Q32c.valid pass
end BoxTrial.TQ11104Q32
