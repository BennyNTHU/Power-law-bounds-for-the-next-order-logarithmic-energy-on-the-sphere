import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15636L0c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15636L0b
namespace BoxTrial.TL15636L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (⟨(1209548966635377/2251799813685248),(4844147451692569/9007199254740992),0,(4998995586381251/1152921504606846976),(4530339750158009/9007199254740992),(288028066012201/562949953421312)⟩ : Box) 2 (1142348600794153/2251799813685248) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15636L0c.jet BoxTrial.P15636L0b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15636L0b.valid BoxTrial.P15636L0c.valid pass
end BoxTrial.TL15636L0
