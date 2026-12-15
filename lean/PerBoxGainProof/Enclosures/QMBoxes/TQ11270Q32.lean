import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11270Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11270Q32b
namespace BoxTrial.TQ11270Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1182766833455603/2251799813685248),(2371485252062267/4503599627370496),(4998995586381251/144115188075855872),(1874623344892969/36028797018963968),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11270Q32c.jet BoxTrial.P11270Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11270Q32b.valid BoxTrial.P11270Q32c.valid pass
end BoxTrial.TQ11270Q32
