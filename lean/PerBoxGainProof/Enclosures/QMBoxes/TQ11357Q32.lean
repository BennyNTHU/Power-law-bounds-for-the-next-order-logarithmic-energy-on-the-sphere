import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11357Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11357Q32b
namespace BoxTrial.TQ11357Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2407194762968633/4503599627370496),(4826292696239387/9007199254740992),0,(4998995586381251/576460752303423488),(8748242276167189/18014398509481984),(2226115222060401/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11357Q32c.jet BoxTrial.P11357Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11357Q32b.valid BoxTrial.P11357Q32c.valid pass
end BoxTrial.TQ11357Q32
