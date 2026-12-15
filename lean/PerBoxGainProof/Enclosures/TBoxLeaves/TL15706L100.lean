import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15706L100c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15706L100b
namespace BoxTrial.TL15706L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(2425049518421815/4503599627370496),(607750275893219/1125899906842624),0,(4998995586381251/576460752303423488),(2226115222060401/4503599627370496),(4530339750158009/9007199254740992)⟩ : Box) 0 (4856050621994691/9007199254740992) true) 1 (4998995586381251/1152921504606846976) false) 2 (8982570194278811/18014398509481984) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15706L100c.jet BoxTrial.P15706L100b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15706L100b.valid BoxTrial.P15706L100c.valid pass
end BoxTrial.TL15706L100
