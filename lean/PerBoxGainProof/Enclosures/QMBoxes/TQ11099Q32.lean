import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11099Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11099Q32b
namespace BoxTrial.TQ11099Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(600310794454393/1125899906842624),(2407194762968633/4503599627370496),0,(4998995586381251/288230376151711744),(4296011832046387/9007199254740992),(8748242276167189/18014398509481984)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11099Q32c.jet BoxTrial.P11099Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11099Q32b.valid BoxTrial.P11099Q32c.valid pass
end BoxTrial.TQ11099Q32
