import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15302Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15302Q32b
namespace BoxTrial.TQ15302Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(607750275893219/1125899906842624),(2436952688723937/4503599627370496),(4998995586381251/144115188075855872),(1562186120744141/36028797018963968),(2030841956967383/4503599627370496),(1054475631502295/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15302Q32c.jet BoxTrial.P15302Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15302Q32b.valid BoxTrial.P15302Q32c.valid pass
end BoxTrial.TQ15302Q32
