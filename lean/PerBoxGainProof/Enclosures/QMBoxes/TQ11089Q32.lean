import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11089Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11089Q32b
namespace BoxTrial.TQ11089Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2407194762968633/4503599627370496),(4826292696239387/9007199254740992),(4998995586381251/576460752303423488),(4998995586381251/288230376151711744),(2030841956967383/4503599627370496),(1054475631502295/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11089Q32c.jet BoxTrial.P11089Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11089Q32b.valid BoxTrial.P11089Q32c.valid pass
end BoxTrial.TQ11089Q32
