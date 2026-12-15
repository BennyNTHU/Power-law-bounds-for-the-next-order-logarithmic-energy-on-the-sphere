import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15847L101c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15847L101b
namespace BoxTrial.TL15847L101
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(2419469907342695/4503599627370496),(4839683762829273/9007199254740992),0,(4998995586381251/4611686018427387904),(1176521422185431/2251799813685248),(2355483760184525/4503599627370496)⟩ : Box) 0 (1209827947189333/2251799813685248) true) 1 (4998995586381251/9223372036854775808) false) 2 (4708526604555387/9007199254740992) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15847L101c.jet BoxTrial.P15847L101b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15847L101b.valid BoxTrial.P15847L101c.valid pass
end BoxTrial.TL15847L101
