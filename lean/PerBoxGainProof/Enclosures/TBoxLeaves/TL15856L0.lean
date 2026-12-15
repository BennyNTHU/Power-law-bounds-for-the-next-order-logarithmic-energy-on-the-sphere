import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15856L0c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15856L0b
namespace BoxTrial.TL15856L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (⟨(2419469907342695/4503599627370496),(1209827947189333/2251799813685248),(4998995586381251/18446744073709551616),(4998995586381251/9223372036854775808),(589176054522839/1125899906842624),(4715849351996375/9007199254740992)⟩ : Box) 0 (4839125801721361/9007199254740992) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15856L0c.jet BoxTrial.P15856L0b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15856L0b.valid BoxTrial.P15856L0c.valid pass
end BoxTrial.TL15856L0
