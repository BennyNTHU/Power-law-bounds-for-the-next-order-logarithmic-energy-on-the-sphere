import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15893L10c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15893L10b
namespace BoxTrial.TL15893L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(1210106927743289/2251799813685248),(2420585829558519/4503599627370496),0,(4998995586381251/4611686018427387904),(1176521422185431/2251799813685248),(4715849351996375/9007199254740992)⟩ : Box) 1 (4998995586381251/9223372036854775808) true) 2 (2355483760184525/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15893L10c.jet BoxTrial.P15893L10b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15893L10b.valid BoxTrial.P15893L10c.valid pass
end BoxTrial.TL15893L10
