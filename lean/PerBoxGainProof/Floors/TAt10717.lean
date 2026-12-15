import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10717
namespace BoxTrial.TAt10717
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10717` (q1) -/
def floorAt : ℚ := 11/100000
theorem marginAt : BoxMarginAt BoxTrial.T10717.target floorAt :=
  taylorMarginAt BoxTrial.T10717.vb BoxTrial.P10717c.valid (s := BoxTrial.T10717.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10717.target (floorOfK 4000 10717 BoxTrial.T10717.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10717
