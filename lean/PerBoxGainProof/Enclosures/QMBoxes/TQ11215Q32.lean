import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11215Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11215Q32b
namespace BoxTrial.TQ11215Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(600310794454393/1125899906842624),(4826292696239387/9007199254740992),(1562186120744141/18014398509481984),(1874623344892969/18014398509481984),(111/256),(2030841956967383/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11215Q32c.jet BoxTrial.P11215Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11215Q32b.valid BoxTrial.P11215Q32c.valid pass
end BoxTrial.TQ11215Q32
