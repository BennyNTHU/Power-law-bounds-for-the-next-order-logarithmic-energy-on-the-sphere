import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15911L001c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15911L001b
namespace BoxTrial.TL15911L001
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(4844147451692569/9007199254740992),(1211780811067025/2251799813685248),0,(4998995586381251/1152921504606846976),(4686558362232423/9007199254740992),(2362806507625513/4503599627370496)⟩ : Box) 1 (4998995586381251/2305843009213693952) false) 0 (2422817673990167/4503599627370496) false) 2 (1176521422185431/2251799813685248) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15911L001c.jet BoxTrial.P15911L001b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15911L001b.valid BoxTrial.P15911L001c.valid pass
end BoxTrial.TL15911L001
