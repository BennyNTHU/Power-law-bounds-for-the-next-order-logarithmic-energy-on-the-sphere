import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11284Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11284Q32b
namespace BoxTrial.TQ11284Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2383388422364389/4503599627370496),(1194670003757725/2251799813685248),(1874623344892969/36028797018963968),(4998995586381251/72057594037927936),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11284Q32c.jet BoxTrial.P11284Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11284Q32b.valid BoxTrial.P11284Q32c.valid pass
end BoxTrial.TQ11284Q32
