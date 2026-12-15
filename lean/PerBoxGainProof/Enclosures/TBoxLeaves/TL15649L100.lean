import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15649L100c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15649L100b
namespace BoxTrial.TL15649L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(1209548966635377/2251799813685248),(2420585829558519/4503599627370496),0,(4998995586381251/2305843009213693952),(2333515517861561/4503599627370496),(4686558362232423/9007199254740992)⟩ : Box) 0 (4839683762829273/9007199254740992) true) 1 (4998995586381251/4611686018427387904) false) 2 (1169198674744443/2251799813685248) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15649L100c.jet BoxTrial.P15649L100b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15649L100b.valid BoxTrial.P15649L100c.valid pass
end BoxTrial.TL15649L100
