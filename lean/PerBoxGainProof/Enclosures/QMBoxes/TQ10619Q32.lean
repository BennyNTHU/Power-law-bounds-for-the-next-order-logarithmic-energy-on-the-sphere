import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10619Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10619Q32b
namespace BoxTrial.TQ10619Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(600310794454393/1125899906842624),(4826292696239387/9007199254740992),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(1718404732818555/4503599627370496),(1874623344892969/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P10619Q32c.jet BoxTrial.P10619Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P10619Q32b.valid BoxTrial.P10619Q32c.valid pass
end BoxTrial.TQ10619Q32
