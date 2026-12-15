import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11492L10c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11492L10b
namespace BoxTrial.TL11492L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(2410170555544163/4503599627370496),(4826292696239387/9007199254740992),0,(4998995586381251/1152921504606846976),(2382333834134815/4503599627370496),(4842776974306837/9007199254740992)⟩ : Box) 0 (301457306478991/562949953421312) true) 2 (2401861160644117/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11492L10c.jet BoxTrial.P11492L10b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11492L10b.valid BoxTrial.P11492L10c.valid pass
end BoxTrial.TL11492L10
