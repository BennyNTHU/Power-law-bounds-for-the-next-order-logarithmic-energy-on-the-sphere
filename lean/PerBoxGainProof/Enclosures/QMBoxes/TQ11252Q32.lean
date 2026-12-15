import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11252Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11252Q32b
namespace BoxTrial.TQ11252Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1182766833455603/2251799813685248),(148589802325833/281474976710656),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11252Q32c.jet BoxTrial.P11252Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11252Q32b.valid BoxTrial.P11252Q32c.valid pass
end BoxTrial.TQ11252Q32
