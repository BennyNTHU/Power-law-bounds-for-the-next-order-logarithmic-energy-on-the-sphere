import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15754L000c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15754L000b
namespace BoxTrial.TL15754L000
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(607750275893219/1125899906842624),(2436952688723937/4503599627370496),0,(4998995586381251/576460752303423488),(288028066012201/562949953421312),(4686558362232423/9007199254740992)⟩ : Box) 0 (4867953792296813/9007199254740992) false) 1 (4998995586381251/1152921504606846976) false) 2 (1161875927303455/2251799813685248) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15754L000c.jet BoxTrial.P15754L000b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15754L000b.valid BoxTrial.P15754L000c.valid pass
end BoxTrial.TL15754L000
