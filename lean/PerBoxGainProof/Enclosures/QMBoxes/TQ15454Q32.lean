import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15454Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15454Q32b
namespace BoxTrial.TQ15454Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2448855859026059/4503599627370496),(76712732630535/140737488355328),(4998995586381251/288230376151711744),(1874623344892969/72057594037927936),(1054475631502295/2251799813685248),(4296011832046387/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15454Q32c.jet BoxTrial.P15454Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15454Q32b.valid BoxTrial.P15454Q32c.valid pass
end BoxTrial.TQ15454Q32
