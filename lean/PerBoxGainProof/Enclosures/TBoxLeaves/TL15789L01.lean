import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15789L01c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15789L01b
namespace BoxTrial.TL15789L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(4826292696239387/9007199254740992),(302015267586903/562949953421312),(4998995586381251/1152921504606846976),(4998995586381251/576460752303423488),(4686558362232423/9007199254740992),(2362806507625513/4503599627370496)⟩ : Box) 0 (2414634244407459/4503599627370496) false) 1 (1874623344892969/288230376151711744) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15789L01c.jet BoxTrial.P15789L01b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15789L01b.valid BoxTrial.P15789L01c.valid pass
end BoxTrial.TL15789L01
