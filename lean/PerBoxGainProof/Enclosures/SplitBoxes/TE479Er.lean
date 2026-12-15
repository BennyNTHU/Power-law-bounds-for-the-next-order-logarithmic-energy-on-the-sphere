import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.SplitBoxes.PE479Erc
import PerBoxGainProof.Enclosures.SplitBoxes.PE479Erb
namespace BoxTrial.TE479Er
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2826560085482915/9007199254740992),(5843570895799779/18014398509481984),(4998995586381251/72057594037927936),(4998995586381251/36028797018963968),(1405967508669727/2251799813685248),(1562186120744141/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.PE479Erc.jet BoxTrial.PE479Erb.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.PE479Erb.valid BoxTrial.PE479Erc.valid pass
end BoxTrial.TE479Er
