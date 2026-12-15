import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15794L111c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15794L111b
namespace BoxTrial.TL15794L111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(302015267586903/562949953421312),(2417610036982989/4503599627370496),0,(4998995586381251/1152921504606846976),(4686558362232423/9007199254740992),(2362806507625513/4503599627370496)⟩ : Box) 1 (4998995586381251/2305843009213693952) true) 2 (1176521422185431/2251799813685248) true) 0 (4833732177678213/9007199254740992) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15794L111c.jet BoxTrial.P15794L111b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15794L111b.valid BoxTrial.P15794L111c.valid pass
end BoxTrial.TL15794L111
