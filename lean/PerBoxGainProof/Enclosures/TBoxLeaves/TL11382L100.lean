import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11382L100c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11382L100b
namespace BoxTrial.TL11382L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(2407194762968633/4503599627370496),(4826292696239387/9007199254740992),(4998995586381251/576460752303423488),(4998995586381251/288230376151711744),(288028066012201/562949953421312),(4686558362232423/9007199254740992)⟩ : Box) 0 (2410170555544163/4503599627370496) true) 1 (1874623344892969/144115188075855872) false) 2 (1161875927303455/2251799813685248) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11382L100c.jet BoxTrial.P11382L100b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11382L100b.valid BoxTrial.P11382L100c.valid pass
end BoxTrial.TL11382L100
