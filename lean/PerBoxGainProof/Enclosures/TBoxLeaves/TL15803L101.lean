import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15803L101c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15803L101b
namespace BoxTrial.TL15803L101
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(4836707970253743/9007199254740992),(1209548966635377/2251799813685248),0,(4998995586381251/2305843009213693952),(1176521422185431/2251799813685248),(4715849351996375/9007199254740992)⟩ : Box) 0 (2418725959198813/4503599627370496) true) 1 (4998995586381251/4611686018427387904) false) 2 (2355483760184525/4503599627370496) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15803L101c.jet BoxTrial.P15803L101b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15803L101b.valid BoxTrial.P15803L101c.valid pass
end BoxTrial.TL15803L101
