import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11110Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11110Q32b
namespace BoxTrial.TQ11110Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2407194762968633/4503599627370496),(4826292696239387/9007199254740992),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(1054475631502295/2251799813685248),(4296011832046387/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11110Q32c.jet BoxTrial.P11110Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11110Q32b.valid BoxTrial.P11110Q32c.valid pass
end BoxTrial.TQ11110Q32
