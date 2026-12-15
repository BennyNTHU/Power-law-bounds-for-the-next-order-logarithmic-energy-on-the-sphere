import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15836L110c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15836L110b
namespace BoxTrial.TL15836L110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(1209548966635377/2251799813685248),(4839683762829273/9007199254740992),0,(4998995586381251/4611686018427387904),(2348161012743537/4503599627370496),(1176521422185431/2251799813685248)⟩ : Box) 0 (2419469907342695/4503599627370496) true) 1 (4998995586381251/9223372036854775808) true) 2 (4701203857114399/9007199254740992) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15836L110c.jet BoxTrial.P15836L110b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15836L110b.valid BoxTrial.P15836L110c.valid pass
end BoxTrial.TL15836L110
