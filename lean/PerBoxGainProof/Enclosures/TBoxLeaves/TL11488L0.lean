import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11488L0c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11488L0b
namespace BoxTrial.TL11488L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (⟨(2410170555544163/4503599627370496),(4826292696239387/9007199254740992),(4998995586381251/1152921504606846976),(4998995586381251/576460752303423488),(4686558362232423/9007199254740992),(2382333834134815/4503599627370496)⟩ : Box) 2 (2362806507625513/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11488L0c.jet BoxTrial.P11488L0b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11488L0b.valid BoxTrial.P11488L0c.valid pass
end BoxTrial.TL11488L0
