import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15806L100c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15806L100b
namespace BoxTrial.TL15806L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(2417610036982989/4503599627370496),(1209548966635377/2251799813685248),(4998995586381251/2305843009213693952),(4998995586381251/1152921504606846976),(4686558362232423/9007199254740992),(1176521422185431/2251799813685248)⟩ : Box) 0 (4836707970253743/9007199254740992) true) 1 (1874623344892969/576460752303423488) false) 2 (2348161012743537/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15806L100c.jet BoxTrial.P15806L100b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15806L100b.valid BoxTrial.P15806L100c.valid pass
end BoxTrial.TL15806L100
