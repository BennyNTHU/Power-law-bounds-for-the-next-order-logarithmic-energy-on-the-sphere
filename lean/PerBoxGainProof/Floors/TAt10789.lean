import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10789
namespace BoxTrial.TAt10789
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10789` (q1) -/
def floorAt : ℚ := 11/50000
theorem marginAt : BoxMarginAt BoxTrial.T10789.target floorAt :=
  taylorMarginAt BoxTrial.T10789.vb BoxTrial.P10789c.valid (s := BoxTrial.T10789.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10789.target (floorOfK 4000 10789 BoxTrial.T10789.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10789
