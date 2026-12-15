import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15859L1c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15859L1b
namespace BoxTrial.TL15859L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (⟨(1209827947189333/2251799813685248),(4839683762829273/9007199254740992),0,(4998995586381251/18446744073709551616),(2355483760184525/4503599627370496),(589176054522839/1125899906842624)⟩ : Box) 0 (2419748887896651/4503599627370496) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15859L1c.jet BoxTrial.P15859L1b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15859L1b.valid BoxTrial.P15859L1c.valid pass
end BoxTrial.TL15859L1
