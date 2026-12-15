import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11070Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11070Q32b
namespace BoxTrial.TQ11070Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1194670003757725/2251799813685248),(600310794454393/1125899906842624),0,(4998995586381251/288230376151711744),(2030841956967383/4503599627370496),(1054475631502295/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11070Q32c.jet BoxTrial.P11070Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11070Q32b.valid BoxTrial.P11070Q32c.valid pass
end BoxTrial.TQ11070Q32
