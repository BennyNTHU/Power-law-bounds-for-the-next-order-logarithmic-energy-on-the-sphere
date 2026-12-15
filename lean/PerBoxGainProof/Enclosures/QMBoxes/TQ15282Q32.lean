import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15282Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15282Q32b
namespace BoxTrial.TQ15282Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4826292696239387/9007199254740992),(1209548966635377/2251799813685248),(1562186120744141/36028797018963968),(1874623344892969/36028797018963968),(4296011832046387/9007199254740992),(8748242276167189/18014398509481984)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15282Q32c.jet BoxTrial.P15282Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15282Q32b.valid BoxTrial.P15282Q32c.valid pass
end BoxTrial.TQ15282Q32
