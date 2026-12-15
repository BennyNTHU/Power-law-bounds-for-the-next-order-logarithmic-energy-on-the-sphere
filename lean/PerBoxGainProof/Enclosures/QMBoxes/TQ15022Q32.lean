import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15022Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15022Q32b
namespace BoxTrial.TQ15022Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1248234270117273/2251799813685248),(627092927634167/1125899906842624),(4998995586381251/144115188075855872),(1874623344892969/36028797018963968),(1718404732818555/4503599627370496),(1874623344892969/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15022Q32c.jet BoxTrial.P15022Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15022Q32b.valid BoxTrial.P15022Q32c.valid pass
end BoxTrial.TQ15022Q32
