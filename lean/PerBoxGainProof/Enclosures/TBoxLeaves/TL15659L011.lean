import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15659L011c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15659L011b
namespace BoxTrial.TL15659L011
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(4844147451692569/9007199254740992),(2425049518421815/4503599627370496),0,(4998995586381251/1152921504606846976),(288028066012201/562949953421312),(1161875927303455/2251799813685248)⟩ : Box) 0 (1211780811067025/2251799813685248) false) 2 (2313988191352259/4503599627370496) true) 1 (4998995586381251/2305843009213693952) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15659L011c.jet BoxTrial.P15659L011b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15659L011b.valid BoxTrial.P15659L011c.valid pass
end BoxTrial.TL15659L011
