import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15016Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15016Q32b
namespace BoxTrial.TQ15016Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4969130739864849/9007199254740992),(1248234270117273/2251799813685248),(4998995586381251/144115188075855872),(1874623344892969/36028797018963968),(1718404732818555/4503599627370496),(898257019427881/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15016Q32c.jet BoxTrial.P15016Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15016Q32b.valid BoxTrial.P15016Q32c.valid pass
end BoxTrial.TQ15016Q32
