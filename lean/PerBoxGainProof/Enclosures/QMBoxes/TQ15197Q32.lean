import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15197Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15197Q32b
namespace BoxTrial.TQ15197Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1209548966635377/2251799813685248),(2425049518421815/4503599627370496),0,(4998995586381251/576460752303423488),(4296011832046387/9007199254740992),(8748242276167189/18014398509481984)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15197Q32c.jet BoxTrial.P15197Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15197Q32b.valid BoxTrial.P15197Q32c.valid pass
end BoxTrial.TQ15197Q32
