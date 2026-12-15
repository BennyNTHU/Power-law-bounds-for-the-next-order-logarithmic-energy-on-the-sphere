import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15789L100c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15789L100b
namespace BoxTrial.TL15789L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(4826292696239387/9007199254740992),(302015267586903/562949953421312),(4998995586381251/1152921504606846976),(4998995586381251/576460752303423488),(4686558362232423/9007199254740992),(2362806507625513/4503599627370496)⟩ : Box) 0 (2414634244407459/4503599627370496) true) 1 (1874623344892969/288230376151711744) false) 2 (1176521422185431/2251799813685248) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15789L100c.jet BoxTrial.P15789L100b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15789L100b.valid BoxTrial.P15789L100c.valid pass
end BoxTrial.TL15789L100
