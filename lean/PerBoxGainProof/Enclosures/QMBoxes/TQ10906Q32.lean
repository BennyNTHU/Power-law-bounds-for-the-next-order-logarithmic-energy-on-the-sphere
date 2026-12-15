import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10906Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10906Q32b
namespace BoxTrial.TQ10906Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1170863663153481/2251799813685248),(588407624152271/1125899906842624),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(4842776974306837/9007199254740992),(4998995586381251/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P10906Q32c.jet BoxTrial.P10906Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P10906Q32b.valid BoxTrial.P10906Q32c.valid pass
end BoxTrial.TQ10906Q32
