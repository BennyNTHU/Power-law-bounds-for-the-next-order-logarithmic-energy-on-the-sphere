import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15381Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15381Q32b
namespace BoxTrial.TQ15381Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2436952688723937/4503599627370496),(1221452136937499/2251799813685248),(4998995586381251/576460752303423488),(4998995586381251/288230376151711744),(2030841956967383/4503599627370496),(1054475631502295/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15381Q32c.jet BoxTrial.P15381Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15381Q32b.valid BoxTrial.P15381Q32c.valid pass
end BoxTrial.TQ15381Q32
