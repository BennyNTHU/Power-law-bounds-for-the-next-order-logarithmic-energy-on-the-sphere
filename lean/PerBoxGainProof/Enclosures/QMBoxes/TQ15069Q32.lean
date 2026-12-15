import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15069Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15069Q32b
namespace BoxTrial.TQ15069Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2472662199630303/4503599627370496),(4969130739864849/9007199254740992),(4998995586381251/72057594037927936),(1562186120744141/18014398509481984),(898257019427881/2251799813685248),(1874623344892969/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15069Q32c.jet BoxTrial.P15069Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15069Q32b.valid BoxTrial.P15069Q32c.valid pass
end BoxTrial.TQ15069Q32
