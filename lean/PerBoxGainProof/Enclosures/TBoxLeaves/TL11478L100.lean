import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11478L100c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11478L100b
namespace BoxTrial.TL11478L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(600310794454393/1125899906842624),(2407194762968633/4503599627370496),0,(4998995586381251/576460752303423488),(2382333834134815/4503599627370496),(4842776974306837/9007199254740992)⟩ : Box) 0 (4808437940786205/9007199254740992) true) 1 (4998995586381251/1152921504606846976) false) 2 (2401861160644117/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11478L100c.jet BoxTrial.P11478L100b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11478L100b.valid BoxTrial.P11478L100c.valid pass
end BoxTrial.TL11478L100
