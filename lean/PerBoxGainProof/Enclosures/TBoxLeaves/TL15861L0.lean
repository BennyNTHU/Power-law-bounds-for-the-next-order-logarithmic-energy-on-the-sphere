import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15861L0c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15861L0b
namespace BoxTrial.TL15861L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (⟨(1209827947189333/2251799813685248),(4839683762829273/9007199254740992),(4998995586381251/18446744073709551616),(4998995586381251/9223372036854775808),(2355483760184525/4503599627370496),(4715849351996375/9007199254740992)⟩ : Box) 2 (589176054522839/1125899906842624) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15861L0c.jet BoxTrial.P15861L0b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15861L0b.valid BoxTrial.P15861L0c.valid pass
end BoxTrial.TL15861L0
