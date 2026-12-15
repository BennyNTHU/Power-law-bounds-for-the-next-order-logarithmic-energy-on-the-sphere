import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15619L0110c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15619L0110b
namespace BoxTrial.TL15619L0110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (cutBox (⟨(2417610036982989/4503599627370496),(1209548966635377/2251799813685248),0,(4998995586381251/1152921504606846976),(1161875927303455/2251799813685248),(4686558362232423/9007199254740992)⟩ : Box) 1 (4998995586381251/2305843009213693952) false) 2 (2333515517861561/4503599627370496) true) 0 (4836707970253743/9007199254740992) true) 1 (4998995586381251/4611686018427387904) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15619L0110c.jet BoxTrial.P15619L0110b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15619L0110b.valid BoxTrial.P15619L0110c.valid pass
end BoxTrial.TL15619L0110
