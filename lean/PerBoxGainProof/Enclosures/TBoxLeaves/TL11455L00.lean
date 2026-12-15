import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11455L00c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11455L00b
namespace BoxTrial.TL11455L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(2395291592666511/4503599627370496),(600310794454393/1125899906842624),(4998995586381251/576460752303423488),(4998995586381251/288230376151711744),(4686558362232423/9007199254740992),(4842776974306837/9007199254740992)⟩ : Box) 0 (4796534770484083/9007199254740992) false) 2 (2382333834134815/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11455L00c.jet BoxTrial.P11455L00b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11455L00b.valid BoxTrial.P11455L00c.valid pass
end BoxTrial.TL11455L00
