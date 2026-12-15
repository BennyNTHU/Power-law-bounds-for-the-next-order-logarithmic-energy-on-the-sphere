import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10655
namespace BoxTrial.TAt10655
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10655` (q1) -/
def floorAt : ℚ := 9/50000
theorem marginAt : BoxMarginAt BoxTrial.T10655.target floorAt :=
  taylorMarginAt BoxTrial.T10655.vb BoxTrial.P10655c.valid (s := BoxTrial.T10655.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10655.target (floorOfK 4000 10655 BoxTrial.T10655.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10655
