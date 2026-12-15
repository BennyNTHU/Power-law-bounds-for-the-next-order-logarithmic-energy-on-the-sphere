import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14979Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14979Q32b
namespace BoxTrial.TQ14979Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2472662199630303/4503599627370496),(4969130739864849/9007199254740992),(1874623344892969/36028797018963968),(4998995586381251/72057594037927936),(1718404732818555/4503599627370496),(898257019427881/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P14979Q32c.jet BoxTrial.P14979Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P14979Q32b.valid BoxTrial.P14979Q32c.valid pass
end BoxTrial.TQ14979Q32
