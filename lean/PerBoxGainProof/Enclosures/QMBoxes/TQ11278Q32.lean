import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11278Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11278Q32b
namespace BoxTrial.TQ11278Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(148589802325833/281474976710656),(2383388422364389/4503599627370496),(4998995586381251/144115188075855872),(1874623344892969/36028797018963968),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11278Q32c.jet BoxTrial.P11278Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11278Q32b.valid BoxTrial.P11278Q32c.valid pass
end BoxTrial.TQ11278Q32
