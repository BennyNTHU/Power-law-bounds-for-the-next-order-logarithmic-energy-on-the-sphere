import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13768Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13768Q32b
namespace BoxTrial.TQ13768Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2347678911458023/4503599627370496),(588407624152271/1125899906842624),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(4998995586381251/9007199254740992),(2577607099227833/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P13768Q32c.jet BoxTrial.P13768Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P13768Q32b.valid BoxTrial.P13768Q32c.valid pass
end BoxTrial.TQ13768Q32
