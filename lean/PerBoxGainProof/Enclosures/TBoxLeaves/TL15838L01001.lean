import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15838L01001c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15838L01001b
namespace BoxTrial.TL15838L01001
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (cutBox (cutBox (⟨(4839683762829273/9007199254740992),(2420585829558519/4503599627370496),0,(4998995586381251/2305843009213693952),(4686558362232423/9007199254740992),(1176521422185431/2251799813685248)⟩ : Box) 1 (4998995586381251/4611686018427387904) false) 2 (2348161012743537/4503599627370496) true) 0 (1210106927743289/2251799813685248) false) 1 (4998995586381251/9223372036854775808) false) 2 (4701203857114399/9007199254740992) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15838L01001c.jet BoxTrial.P15838L01001b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15838L01001b.valid BoxTrial.P15838L01001c.valid pass
end BoxTrial.TL15838L01001
