import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15662L00c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15662L00b
namespace BoxTrial.TL15662L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(4844147451692569/9007199254740992),(2425049518421815/4503599627370496),(4998995586381251/1152921504606846976),(4998995586381251/576460752303423488),(288028066012201/562949953421312),(1161875927303455/2251799813685248)⟩ : Box) 0 (1211780811067025/2251799813685248) false) 2 (2313988191352259/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15662L00c.jet BoxTrial.P15662L00b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15662L00b.valid BoxTrial.P15662L00c.valid pass
end BoxTrial.TL15662L00
