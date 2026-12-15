import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10879L0c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10879L0b
namespace BoxTrial.TL10879L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (⟨(588407624152271/1125899906842624),(1182766833455603/2251799813685248),0,(4998995586381251/144115188075855872),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992)⟩ : Box) 1 (4998995586381251/288230376151711744) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P10879L0c.jet BoxTrial.P10879L0b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P10879L0b.valid BoxTrial.P10879L0c.valid pass
end BoxTrial.TL10879L0
