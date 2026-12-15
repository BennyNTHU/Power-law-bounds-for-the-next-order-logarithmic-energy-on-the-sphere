import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15696Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15696Q32b
namespace BoxTrial.TQ15696Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4856050621994691/9007199254740992),(607750275893219/1125899906842624),0,(4998995586381251/576460752303423488),(8748242276167189/18014398509481984),(2206587895551099/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor (K4: staged quad 1243662897e-15 rounded down) -/
def floorAt : ℚ := 3/2500000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P15696Q32b.valid BoxTrial.P15696Q32c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TQ15696Q32
