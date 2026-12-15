import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.P16017Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.P16017Q32b
namespace BoxTrial.TQ16017Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2460759029328181/4503599627370496),(1233355307239621/2251799813685248),(4998995586381251/288230376151711744),(1874623344892969/72057594037927936),(2030841956967383/4503599627370496),(1054475631502295/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P16017Q32c.jet BoxTrial.P16017Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P16017Q32b.valid BoxTrial.P16017Q32c.valid pass
end BoxTrial.TQ16017Q32
