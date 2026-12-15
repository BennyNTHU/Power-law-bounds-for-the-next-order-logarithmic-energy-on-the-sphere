import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10611
namespace BoxTrial.TAt10611
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10611` (q1) -/
def floorAt : ℚ := 11/125000
theorem marginAt : BoxMarginAt BoxTrial.T10611.target floorAt :=
  taylorMarginAt BoxTrial.T10611.vb BoxTrial.P10611c.valid (s := BoxTrial.T10611.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10611.target (floorOfK 4000 10611 BoxTrial.T10611.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10611
