import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11490L10c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11490L10b
namespace BoxTrial.TL11490L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(2407194762968633/4503599627370496),(2410170555544163/4503599627370496),0,(4998995586381251/576460752303423488),(2382333834134815/4503599627370496),(4842776974306837/9007199254740992)⟩ : Box) 1 (4998995586381251/1152921504606846976) true) 2 (2401861160644117/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11490L10c.jet BoxTrial.P11490L10b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11490L10b.valid BoxTrial.P11490L10c.valid pass
end BoxTrial.TL11490L10
