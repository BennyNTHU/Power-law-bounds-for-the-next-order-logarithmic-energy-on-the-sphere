import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.SplitBoxes.PE15855Erc
import PerBoxGainProof.Enclosures.SplitBoxes.PE15855Erb
namespace BoxTrial.TE15855Er
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2419469907342695/4503599627370496),(1209827947189333/2251799813685248),(4998995586381251/18446744073709551616),(4998995586381251/9223372036854775808),(2355483760184525/4503599627370496),(589176054522839/1125899906842624)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.PE15855Erc.jet BoxTrial.PE15855Erb.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.PE15855Erb.valid BoxTrial.PE15855Erc.valid pass
end BoxTrial.TE15855Er
