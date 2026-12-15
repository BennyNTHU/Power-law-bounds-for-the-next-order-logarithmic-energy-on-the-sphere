import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15152Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15152Q32b
namespace BoxTrial.TQ15152Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4826292696239387/9007199254740992),(2425049518421815/4503599627370496),(4998995586381251/144115188075855872),(1874623344892969/36028797018963968),(111/256),(2030841956967383/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15152Q32c.jet BoxTrial.P15152Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15152Q32b.valid BoxTrial.P15152Q32c.valid pass
end BoxTrial.TQ15152Q32
