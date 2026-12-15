import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15960L00c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15960L00b
namespace BoxTrial.TL15960L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(2448855859026059/4503599627370496),(76712732630535/140737488355328),0,(4998995586381251/288230376151711744),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992)⟩ : Box) 1 (4998995586381251/576460752303423488) false) 2 (2226115222060401/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15960L00c.jet BoxTrial.P15960L00b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15960L00b.valid BoxTrial.P15960L00c.valid pass
end BoxTrial.TL15960L00
