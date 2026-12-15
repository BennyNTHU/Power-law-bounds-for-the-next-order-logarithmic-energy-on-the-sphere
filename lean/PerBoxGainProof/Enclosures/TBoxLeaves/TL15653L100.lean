import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15653L100c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15653L100b
namespace BoxTrial.TL15653L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(2420585829558519/4503599627370496),(4844147451692569/9007199254740992),(4998995586381251/2305843009213693952),(4998995586381251/1152921504606846976),(1161875927303455/2251799813685248),(4686558362232423/9007199254740992)⟩ : Box) 2 (2333515517861561/4503599627370496) true) 0 (1210664888851201/2251799813685248) false) 1 (1874623344892969/576460752303423488) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15653L100c.jet BoxTrial.P15653L100b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15653L100b.valid BoxTrial.P15653L100c.valid pass
end BoxTrial.TL15653L100
