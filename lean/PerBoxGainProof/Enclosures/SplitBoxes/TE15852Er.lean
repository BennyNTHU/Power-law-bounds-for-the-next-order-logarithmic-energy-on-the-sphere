import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.SplitBoxes.PE15852Erc
import PerBoxGainProof.Enclosures.SplitBoxes.PE15852Erb
namespace BoxTrial.TE15852Er
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2419469907342695/4503599627370496),(1209827947189333/2251799813685248),0,(4998995586381251/18446744073709551616),(2355483760184525/4503599627370496),(589176054522839/1125899906842624)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.PE15852Erc.jet BoxTrial.PE15852Erb.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.PE15852Erb.valid BoxTrial.PE15852Erc.valid pass
end BoxTrial.TE15852Er
