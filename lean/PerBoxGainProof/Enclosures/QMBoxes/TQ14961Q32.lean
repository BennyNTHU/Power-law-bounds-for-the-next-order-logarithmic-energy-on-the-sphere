import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14961Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14961Q32b
namespace BoxTrial.TQ14961Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2460759029328181/4503599627370496),(2472662199630303/4503599627370496),(4998995586381251/144115188075855872),(1874623344892969/36028797018963968),(1562186120744141/4503599627370496),(1718404732818555/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P14961Q32c.jet BoxTrial.P14961Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P14961Q32b.valid BoxTrial.P14961Q32c.valid pass
end BoxTrial.TQ14961Q32
