import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14879Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14879Q32b
namespace BoxTrial.TQ14879Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2436952688723937/4503599627370496),(2448855859026059/4503599627370496),(1562186120744141/18014398509481984),(1874623344892969/18014398509481984),(898257019427881/2251799813685248),(1874623344892969/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P14879Q32c.jet BoxTrial.P14879Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P14879Q32b.valid BoxTrial.P14879Q32c.valid pass
end BoxTrial.TQ14879Q32
