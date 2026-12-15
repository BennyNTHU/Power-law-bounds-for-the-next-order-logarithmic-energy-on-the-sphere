import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.SplitBoxes.PE475Erc
import PerBoxGainProof.Enclosures.SplitBoxes.PE475Erb
namespace BoxTrial.TE475Er
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2826560085482915/9007199254740992),(5843570895799779/18014398509481984),0,(4998995586381251/72057594037927936),(4998995586381251/9007199254740992),(1405967508669727/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.PE475Erc.jet BoxTrial.PE475Erb.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.PE475Erb.valid BoxTrial.PE475Erc.valid pass
end BoxTrial.TE475Er
