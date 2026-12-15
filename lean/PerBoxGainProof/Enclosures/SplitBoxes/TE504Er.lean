import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.SplitBoxes.PE504Erc
import PerBoxGainProof.Enclosures.SplitBoxes.PE504Erb
namespace BoxTrial.TE504Er
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2826560085482915/9007199254740992),(5843570895799779/18014398509481984),0,(4998995586381251/72057594037927936),(1562186120744141/2251799813685248),(1718404732818555/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.PE504Erc.jet BoxTrial.PE504Erb.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.PE504Erb.valid BoxTrial.PE504Erc.valid pass
end BoxTrial.TE504Er
