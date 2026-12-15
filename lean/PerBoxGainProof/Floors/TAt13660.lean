import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13660
namespace BoxTrial.TAt13660
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13660` (q1) -/
def floorAt : ℚ := 1/3125
theorem marginAt : BoxMarginAt BoxTrial.T13660.target floorAt :=
  taylorMarginAt BoxTrial.T13660.vb BoxTrial.P13660c.valid (s := BoxTrial.T13660.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13660.target (floorOfK 4000 13660 BoxTrial.T13660.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13660
