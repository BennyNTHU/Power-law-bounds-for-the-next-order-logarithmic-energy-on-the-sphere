import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15960L10c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15960L10b
namespace BoxTrial.TL15960L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(2448855859026059/4503599627370496),(76712732630535/140737488355328),0,(4998995586381251/288230376151711744),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992)⟩ : Box) 1 (4998995586381251/576460752303423488) true) 2 (2226115222060401/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor of this leaf (K4: staged quad 17726233552e-15 rounded down) -/
def floorAt : ℚ := 17/1000000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P15960L10b.valid BoxTrial.P15960L10c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TL15960L10
