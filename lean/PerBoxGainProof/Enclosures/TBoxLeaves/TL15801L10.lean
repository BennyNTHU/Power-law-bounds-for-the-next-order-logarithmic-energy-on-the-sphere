import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15801L10c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15801L10b
namespace BoxTrial.TL15801L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(2417610036982989/4503599627370496),(4836707970253743/9007199254740992),0,(4998995586381251/2305843009213693952),(1176521422185431/2251799813685248),(2362806507625513/4503599627370496)⟩ : Box) 1 (4998995586381251/4611686018427387904) true) 2 (4715849351996375/9007199254740992) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15801L10c.jet BoxTrial.P15801L10b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15801L10b.valid BoxTrial.P15801L10c.valid pass
end BoxTrial.TL15801L10
