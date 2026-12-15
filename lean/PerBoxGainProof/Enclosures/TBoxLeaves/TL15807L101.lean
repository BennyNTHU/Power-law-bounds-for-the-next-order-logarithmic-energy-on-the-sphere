import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15807L101c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15807L101b
namespace BoxTrial.TL15807L101
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(2417610036982989/4503599627370496),(1209548966635377/2251799813685248),(4998995586381251/2305843009213693952),(4998995586381251/1152921504606846976),(1176521422185431/2251799813685248),(2362806507625513/4503599627370496)⟩ : Box) 0 (4836707970253743/9007199254740992) true) 1 (1874623344892969/576460752303423488) false) 2 (4715849351996375/9007199254740992) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15807L101c.jet BoxTrial.P15807L101b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15807L101b.valid BoxTrial.P15807L101c.valid pass
end BoxTrial.TL15807L101
