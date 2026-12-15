import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11497L10c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11497L10b
namespace BoxTrial.TL11497L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(2410170555544163/4503599627370496),(4826292696239387/9007199254740992),(4998995586381251/576460752303423488),(4998995586381251/288230376151711744),(4686558362232423/9007199254740992),(2382333834134815/4503599627370496)⟩ : Box) 1 (1874623344892969/144115188075855872) true) 2 (2362806507625513/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11497L10c.jet BoxTrial.P11497L10b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11497L10b.valid BoxTrial.P11497L10c.valid pass
end BoxTrial.TL11497L10
