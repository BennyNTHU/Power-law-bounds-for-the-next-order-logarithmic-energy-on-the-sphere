import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10926Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10926Q32b
namespace BoxTrial.TQ10926Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2359582081760145/4503599627370496),(1182766833455603/2251799813685248),(4998995586381251/144115188075855872),(1874623344892969/36028797018963968),(4686558362232423/9007199254740992),(4842776974306837/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P10926Q32c.jet BoxTrial.P10926Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P10926Q32b.valid BoxTrial.P10926Q32c.valid pass
end BoxTrial.TQ10926Q32
