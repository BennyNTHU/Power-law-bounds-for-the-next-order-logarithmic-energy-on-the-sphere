import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15719L10c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15719L10b
namespace BoxTrial.TL15719L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(607750275893219/1125899906842624),(2436952688723937/4503599627370496),0,(4998995586381251/576460752303423488),(2226115222060401/4503599627370496),(4530339750158009/9007199254740992)⟩ : Box) 0 (4867953792296813/9007199254740992) true) 1 (4998995586381251/1152921504606846976) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15719L10c.jet BoxTrial.P15719L10b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15719L10b.valid BoxTrial.P15719L10c.valid pass
end BoxTrial.TL15719L10
