import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8160
namespace BoxTrial.TAt8160
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8160` (q1) -/
def floorAt : ℚ := 3/12500
theorem marginAt : BoxMarginAt BoxTrial.T8160.target floorAt :=
  taylorMarginAt BoxTrial.T8160.vb BoxTrial.P8160c.valid (s := BoxTrial.T8160.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8160.target (floorOfK 4000 8160 BoxTrial.T8160.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8160
