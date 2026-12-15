import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11378L10c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11378L10b
namespace BoxTrial.TL11378L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(2407194762968633/4503599627370496),(4826292696239387/9007199254740992),0,(4998995586381251/576460752303423488),(4530339750158009/9007199254740992),(288028066012201/562949953421312)⟩ : Box) 0 (2410170555544163/4503599627370496) true) 1 (4998995586381251/1152921504606846976) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11378L10c.jet BoxTrial.P11378L10b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11378L10b.valid BoxTrial.P11378L10c.valid pass
end BoxTrial.TL11378L10
