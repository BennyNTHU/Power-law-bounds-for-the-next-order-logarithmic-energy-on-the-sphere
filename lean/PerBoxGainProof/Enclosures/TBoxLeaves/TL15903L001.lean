import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15903L001c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15903L001b
namespace BoxTrial.TL15903L001
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(2420585829558519/4503599627370496),(1210664888851201/2251799813685248),0,(4998995586381251/2305843009213693952),(1176521422185431/2251799813685248),(2362806507625513/4503599627370496)⟩ : Box) 1 (4998995586381251/4611686018427387904) false) 0 (4841915607260921/9007199254740992) false) 2 (4715849351996375/9007199254740992) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15903L001c.jet BoxTrial.P15903L001b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15903L001b.valid BoxTrial.P15903L001c.valid pass
end BoxTrial.TL15903L001
