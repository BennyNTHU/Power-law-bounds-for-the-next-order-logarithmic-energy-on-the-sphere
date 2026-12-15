import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.P1628Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.P1628Q32b
namespace BoxTrial.TQ1628Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(6129246983050703/18014398509481984),(3112236172733839/9007199254740992),0,(4998995586381251/72057594037927936),(1562186120744141/2251799813685248),(1718404732818555/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P1628Q32c.jet BoxTrial.P1628Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P1628Q32b.valid BoxTrial.P1628Q32c.valid pass
end BoxTrial.TQ1628Q32
