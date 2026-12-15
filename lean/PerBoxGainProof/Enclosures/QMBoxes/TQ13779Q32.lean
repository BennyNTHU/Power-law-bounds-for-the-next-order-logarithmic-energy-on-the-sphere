import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13779Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13779Q32b
namespace BoxTrial.TQ13779Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2359582081760145/4503599627370496),(1182766833455603/2251799813685248),0,(4998995586381251/288230376151711744),(4998995586381251/9007199254740992),(2538552446209229/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P13779Q32c.jet BoxTrial.P13779Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P13779Q32b.valid BoxTrial.P13779Q32c.valid pass
end BoxTrial.TQ13779Q32
