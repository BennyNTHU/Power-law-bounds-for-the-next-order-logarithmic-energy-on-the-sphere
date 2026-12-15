import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8122
namespace BoxTrial.TAt8122
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8122` (q1) -/
def floorAt : ℚ := 19/100000
theorem marginAt : BoxMarginAt BoxTrial.T8122.target floorAt :=
  taylorMarginAt BoxTrial.T8122.vb BoxTrial.P8122c.valid (s := BoxTrial.T8122.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8122.target (floorOfK 4000 8122 BoxTrial.T8122.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8122
