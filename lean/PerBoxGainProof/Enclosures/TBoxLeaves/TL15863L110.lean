import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15863L110c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15863L110b
namespace BoxTrial.TL15863L110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(1209548966635377/2251799813685248),(4839683762829273/9007199254740992),(4998995586381251/4611686018427387904),(4998995586381251/2305843009213693952),(1176521422185431/2251799813685248),(4715849351996375/9007199254740992)⟩ : Box) 0 (2419469907342695/4503599627370496) true) 2 (2355483760184525/4503599627370496) true) 1 (1874623344892969/1152921504606846976) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15863L110c.jet BoxTrial.P15863L110b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15863L110b.valid BoxTrial.P15863L110c.valid pass
end BoxTrial.TL15863L110
