import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.SplitBoxes.PE15835Erc
import PerBoxGainProof.Enclosures.SplitBoxes.PE15835Erb
namespace BoxTrial.TE15835Er
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1209548966635377/2251799813685248),(4839683762829273/9007199254740992),0,(4998995586381251/4611686018427387904),(4686558362232423/9007199254740992),(2348161012743537/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.PE15835Erc.jet BoxTrial.PE15835Erb.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.PE15835Erb.valid BoxTrial.PE15835Erc.valid pass
end BoxTrial.TE15835Er
