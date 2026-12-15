import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.P16046Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.P16046Q32b
namespace BoxTrial.TQ16046Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(619653446195341/1125899906842624),(4969130739864849/9007199254740992),0,(4998995586381251/288230376151711744),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P16046Q32c.jet BoxTrial.P16046Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P16046Q32b.valid BoxTrial.P16046Q32c.valid pass
end BoxTrial.TQ16046Q32
