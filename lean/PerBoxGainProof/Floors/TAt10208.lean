import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10208
namespace BoxTrial.TAt10208
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10208` (q1) -/
def floorAt : ℚ := 9/50000
theorem marginAt : BoxMarginAt BoxTrial.T10208.target floorAt :=
  taylorMarginAt BoxTrial.T10208.vb BoxTrial.P10208c.valid (s := BoxTrial.T10208.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10208.target (floorOfK 4000 10208 BoxTrial.T10208.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10208
