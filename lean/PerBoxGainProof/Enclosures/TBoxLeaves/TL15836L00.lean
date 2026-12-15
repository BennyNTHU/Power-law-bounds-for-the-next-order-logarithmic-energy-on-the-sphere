import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15836L00c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15836L00b
namespace BoxTrial.TL15836L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(1209548966635377/2251799813685248),(4839683762829273/9007199254740992),0,(4998995586381251/4611686018427387904),(2348161012743537/4503599627370496),(1176521422185431/2251799813685248)⟩ : Box) 0 (2419469907342695/4503599627370496) false) 1 (4998995586381251/9223372036854775808) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15836L00c.jet BoxTrial.P15836L00b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15836L00b.valid BoxTrial.P15836L00c.valid pass
end BoxTrial.TL15836L00
