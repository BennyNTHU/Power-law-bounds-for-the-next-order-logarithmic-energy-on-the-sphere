import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.P16001Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.P16001Q32b
namespace BoxTrial.TQ16001Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2472662199630303/4503599627370496),(4969130739864849/9007199254740992),(4998995586381251/144115188075855872),(1874623344892969/36028797018963968),(1874623344892969/4503599627370496),(111/256)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P16001Q32c.jet BoxTrial.P16001Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P16001Q32b.valid BoxTrial.P16001Q32c.valid pass
end BoxTrial.TQ16001Q32
