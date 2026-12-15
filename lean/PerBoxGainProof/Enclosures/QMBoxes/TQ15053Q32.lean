import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15053Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15053Q32b
namespace BoxTrial.TQ15053Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2460759029328181/4503599627370496),(2472662199630303/4503599627370496),(4998995586381251/72057594037927936),(1562186120744141/18014398509481984),(1562186120744141/4503599627370496),(1718404732818555/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15053Q32c.jet BoxTrial.P15053Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15053Q32b.valid BoxTrial.P15053Q32c.valid pass
end BoxTrial.TQ15053Q32
