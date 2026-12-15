import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11461L100c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11461L100b
namespace BoxTrial.TL11461L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(2395291592666511/4503599627370496),(600310794454393/1125899906842624),0,(4998995586381251/576460752303423488),(4842776974306837/9007199254740992),(4998995586381251/9007199254740992)⟩ : Box) 0 (4796534770484083/9007199254740992) true) 1 (4998995586381251/1152921504606846976) false) 2 (1230221570086011/2251799813685248) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11461L100c.jet BoxTrial.P11461L100b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11461L100b.valid BoxTrial.P11461L100c.valid pass
end BoxTrial.TL11461L100
