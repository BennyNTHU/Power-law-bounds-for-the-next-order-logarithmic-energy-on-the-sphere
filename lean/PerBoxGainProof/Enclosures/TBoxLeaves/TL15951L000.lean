import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15951L000c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15951L000b
namespace BoxTrial.TL15951L000
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(2436952688723937/4503599627370496),(1221452136937499/2251799813685248),0,(4998995586381251/576460752303423488),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992)⟩ : Box) 0 (4879856962598935/9007199254740992) false) 1 (4998995586381251/1152921504606846976) false) 2 (288028066012201/562949953421312) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15951L000c.jet BoxTrial.P15951L000b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15951L000b.valid BoxTrial.P15951L000c.valid pass
end BoxTrial.TL15951L000
