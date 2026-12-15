import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11439Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11439Q32b
namespace BoxTrial.TQ11439Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2407194762968633/4503599627370496),(4826292696239387/9007199254740992),(1562186120744141/36028797018963968),(1874623344892969/36028797018963968),(8748242276167189/18014398509481984),(2226115222060401/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11439Q32c.jet BoxTrial.P11439Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11439Q32b.valid BoxTrial.P11439Q32c.valid pass
end BoxTrial.TQ11439Q32
