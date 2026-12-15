import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15837L111c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15837L111b
namespace BoxTrial.TL15837L111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(1209548966635377/2251799813685248),(4839683762829273/9007199254740992),(4998995586381251/4611686018427387904),(4998995586381251/2305843009213693952),(4686558362232423/9007199254740992),(1176521422185431/2251799813685248)⟩ : Box) 2 (2348161012743537/4503599627370496) true) 0 (2419469907342695/4503599627370496) true) 1 (1874623344892969/1152921504606846976) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15837L111c.jet BoxTrial.P15837L111b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15837L111b.valid BoxTrial.P15837L111c.valid pass
end BoxTrial.TL15837L111
