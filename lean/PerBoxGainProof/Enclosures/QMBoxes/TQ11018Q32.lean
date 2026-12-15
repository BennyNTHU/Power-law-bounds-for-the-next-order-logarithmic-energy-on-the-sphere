import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11018Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11018Q32b
namespace BoxTrial.TQ11018Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(148589802325833/281474976710656),(1194670003757725/2251799813685248),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11018Q32c.jet BoxTrial.P11018Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11018Q32b.valid BoxTrial.P11018Q32c.valid pass
end BoxTrial.TQ11018Q32
