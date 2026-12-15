import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.P16074Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.P16074Q32b
namespace BoxTrial.TQ16074Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1248234270117273/2251799813685248),(627092927634167/1125899906842624),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(1874623344892969/4503599627370496),(111/256)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P16074Q32c.jet BoxTrial.P16074Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P16074Q32b.valid BoxTrial.P16074Q32c.valid pass
end BoxTrial.TQ16074Q32
