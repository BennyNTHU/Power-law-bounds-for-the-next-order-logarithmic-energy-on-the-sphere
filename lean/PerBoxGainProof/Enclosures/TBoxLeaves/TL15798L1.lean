import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15798L1c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15798L1b
namespace BoxTrial.TL15798L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (⟨(2417610036982989/4503599627370496),(4836707970253743/9007199254740992),0,(4998995586381251/2305843009213693952),(4686558362232423/9007199254740992),(1176521422185431/2251799813685248)⟩ : Box) 1 (4998995586381251/4611686018427387904) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15798L1c.jet BoxTrial.P15798L1b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15798L1b.valid BoxTrial.P15798L1c.valid pass
end BoxTrial.TL15798L1
