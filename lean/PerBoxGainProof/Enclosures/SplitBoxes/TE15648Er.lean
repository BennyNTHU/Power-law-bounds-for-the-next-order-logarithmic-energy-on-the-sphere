import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.SplitBoxes.PE15648Erc
import PerBoxGainProof.Enclosures.SplitBoxes.PE15648Erb
namespace BoxTrial.TE15648Er
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1209548966635377/2251799813685248),(2420585829558519/4503599627370496),0,(4998995586381251/2305843009213693952),(1161875927303455/2251799813685248),(2333515517861561/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.PE15648Erc.jet BoxTrial.PE15648Erb.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.PE15648Erb.valid BoxTrial.PE15648Erc.valid pass
end BoxTrial.TE15648Er
