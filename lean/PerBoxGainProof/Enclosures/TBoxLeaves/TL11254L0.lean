import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11254L0c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11254L0b
namespace BoxTrial.TL11254L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (⟨(1182766833455603/2251799813685248),(148589802325833/281474976710656),0,(4998995586381251/288230376151711744),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992)⟩ : Box) 0 (2371485252062267/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11254L0c.jet BoxTrial.P11254L0b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11254L0b.valid BoxTrial.P11254L0c.valid pass
end BoxTrial.TL11254L0
