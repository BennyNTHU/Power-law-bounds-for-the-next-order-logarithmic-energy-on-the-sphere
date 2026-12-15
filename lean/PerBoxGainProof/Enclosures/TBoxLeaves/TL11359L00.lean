import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11359L00c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11359L00b
namespace BoxTrial.TL11359L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(2407194762968633/4503599627370496),(4826292696239387/9007199254740992),0,(4998995586381251/288230376151711744),(2226115222060401/4503599627370496),(4530339750158009/9007199254740992)⟩ : Box) 0 (2410170555544163/4503599627370496) false) 1 (4998995586381251/576460752303423488) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11359L00c.jet BoxTrial.P11359L00b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11359L00b.valid BoxTrial.P11359L00c.valid pass
end BoxTrial.TL11359L00
