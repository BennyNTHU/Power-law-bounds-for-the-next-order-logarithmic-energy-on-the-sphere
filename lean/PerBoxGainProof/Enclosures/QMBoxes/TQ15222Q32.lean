import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15222Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15222Q32b
namespace BoxTrial.TQ15222Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(607750275893219/1125899906842624),(2436952688723937/4503599627370496),0,(4998995586381251/576460752303423488),(2030841956967383/4503599627370496),(4139793219971973/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15222Q32c.jet BoxTrial.P15222Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15222Q32b.valid BoxTrial.P15222Q32c.valid pass
end BoxTrial.TQ15222Q32
