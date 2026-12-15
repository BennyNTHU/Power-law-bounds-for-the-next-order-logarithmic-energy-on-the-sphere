import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.SplitBoxes.PE483Erc
import PerBoxGainProof.Enclosures.SplitBoxes.PE483Erb
namespace BoxTrial.TE483Er
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(682833680766485/2251799813685248),(2826560085482915/9007199254740992),0,(4998995586381251/72057594037927936),(1562186120744141/2251799813685248),(1718404732818555/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.PE483Erc.jet BoxTrial.PE483Erb.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.PE483Erb.valid BoxTrial.PE483Erc.valid pass
end BoxTrial.TE483Er
