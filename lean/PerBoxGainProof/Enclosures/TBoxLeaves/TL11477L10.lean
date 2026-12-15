import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11477L10c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11477L10b
namespace BoxTrial.TL11477L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(600310794454393/1125899906842624),(2407194762968633/4503599627370496),0,(4998995586381251/576460752303423488),(4686558362232423/9007199254740992),(2382333834134815/4503599627370496)⟩ : Box) 0 (4808437940786205/9007199254740992) true) 1 (4998995586381251/1152921504606846976) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11477L10c.jet BoxTrial.P11477L10b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11477L10b.valid BoxTrial.P11477L10c.valid pass
end BoxTrial.TL11477L10
