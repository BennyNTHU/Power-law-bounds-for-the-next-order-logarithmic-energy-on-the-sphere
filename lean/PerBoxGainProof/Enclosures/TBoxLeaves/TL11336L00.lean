import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11336L00c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11336L00b
namespace BoxTrial.TL11336L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(1194670003757725/2251799813685248),(2395291592666511/4503599627370496),0,(4998995586381251/288230376151711744),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992)⟩ : Box) 1 (4998995586381251/576460752303423488) false) 2 (288028066012201/562949953421312) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11336L00c.jet BoxTrial.P11336L00b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11336L00b.valid BoxTrial.P11336L00c.valid pass
end BoxTrial.TL11336L00
