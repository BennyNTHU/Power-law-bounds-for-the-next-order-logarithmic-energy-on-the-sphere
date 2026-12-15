import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14749Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14749Q32b
namespace BoxTrial.TQ14749Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2425049518421815/4503599627370496),(2436952688723937/4503599627370496),(1874623344892969/36028797018963968),(4998995586381251/72057594037927936),(898257019427881/2251799813685248),(1874623344892969/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P14749Q32c.jet BoxTrial.P14749Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P14749Q32b.valid BoxTrial.P14749Q32c.valid pass
end BoxTrial.TQ14749Q32
