import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.P1701Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.P1701Q32b
namespace BoxTrial.TQ1701Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(47140793911201/140737488355328),(6129246983050703/18014398509481984),(8748242276167189/36028797018963968),(4998995586381251/18014398509481984),(1405967508669727/2251799813685248),(1562186120744141/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor (K4: staged quad 34885500898601e-15 rounded down) -/
def floorAt : ℚ := 17/500
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P1701Q32b.valid BoxTrial.P1701Q32c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TQ1701Q32
