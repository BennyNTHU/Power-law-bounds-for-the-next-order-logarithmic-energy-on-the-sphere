import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15397Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15397Q32b
namespace BoxTrial.TQ15397Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2436952688723937/4503599627370496),(1221452136937499/2251799813685248),(4998995586381251/576460752303423488),(4998995586381251/288230376151711744),(1054475631502295/2251799813685248),(4296011832046387/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15397Q32c.jet BoxTrial.P15397Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15397Q32b.valid BoxTrial.P15397Q32c.valid pass
end BoxTrial.TQ15397Q32
