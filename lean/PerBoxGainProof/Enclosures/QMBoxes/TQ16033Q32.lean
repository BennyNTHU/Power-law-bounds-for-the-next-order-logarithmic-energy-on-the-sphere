import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.P16033Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.P16033Q32b
namespace BoxTrial.TQ16033Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1233355307239621/2251799813685248),(2472662199630303/4503599627370496),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(1054475631502295/2251799813685248),(4296011832046387/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P16033Q32c.jet BoxTrial.P16033Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P16033Q32b.valid BoxTrial.P16033Q32c.valid pass
end BoxTrial.TQ16033Q32
