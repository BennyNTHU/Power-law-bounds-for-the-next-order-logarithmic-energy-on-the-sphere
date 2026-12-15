import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15512Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15512Q32b
namespace BoxTrial.TQ15512Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2425049518421815/4503599627370496),(2436952688723937/4503599627370496),(4998995586381251/72057594037927936),(1562186120744141/18014398509481984),(1874623344892969/4503599627370496),(111/256)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15512Q32c.jet BoxTrial.P15512Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15512Q32b.valid BoxTrial.P15512Q32c.valid pass
end BoxTrial.TQ15512Q32
