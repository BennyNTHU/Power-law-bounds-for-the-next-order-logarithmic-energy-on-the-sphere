import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15613L0c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15613L0b
namespace BoxTrial.TL15613L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (⟨(4826292696239387/9007199254740992),(302015267586903/562949953421312),(4998995586381251/1152921504606846976),(4998995586381251/576460752303423488),(288028066012201/562949953421312),(4686558362232423/9007199254740992)⟩ : Box) 2 (1161875927303455/2251799813685248) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15613L0c.jet BoxTrial.P15613L0b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15613L0b.valid BoxTrial.P15613L0c.valid pass
end BoxTrial.TL15613L0
