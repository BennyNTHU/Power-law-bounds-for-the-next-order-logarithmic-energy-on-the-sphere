import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.P1913Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.P1913Q32b
namespace BoxTrial.TQ1913Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(3112236172733839/9007199254740992),(6319697707884653/18014398509481984),(4998995586381251/36028797018963968),(1874623344892969/9007199254740992),(4998995586381251/9007199254740992),(1405967508669727/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P1913Q32c.jet BoxTrial.P1913Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P1913Q32b.valid BoxTrial.P1913Q32c.valid pass
end BoxTrial.TQ1913Q32
