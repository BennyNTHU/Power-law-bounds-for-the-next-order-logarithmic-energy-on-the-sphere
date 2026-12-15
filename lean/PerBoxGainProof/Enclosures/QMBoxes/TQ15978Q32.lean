import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15978Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15978Q32b
namespace BoxTrial.TQ15978Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1233355307239621/2251799813685248),(2472662199630303/4503599627370496),0,(4998995586381251/288230376151711744),(111/256),(2030841956967383/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15978Q32c.jet BoxTrial.P15978Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15978Q32b.valid BoxTrial.P15978Q32c.valid pass
end BoxTrial.TQ15978Q32
