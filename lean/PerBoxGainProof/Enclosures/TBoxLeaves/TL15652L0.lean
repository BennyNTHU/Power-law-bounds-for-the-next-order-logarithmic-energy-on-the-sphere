import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15652L0c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15652L0b
namespace BoxTrial.TL15652L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (⟨(2420585829558519/4503599627370496),(4844147451692569/9007199254740992),0,(4998995586381251/2305843009213693952),(1161875927303455/2251799813685248),(4686558362232423/9007199254740992)⟩ : Box) 2 (2333515517861561/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15652L0c.jet BoxTrial.P15652L0b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15652L0b.valid BoxTrial.P15652L0c.valid pass
end BoxTrial.TL15652L0
