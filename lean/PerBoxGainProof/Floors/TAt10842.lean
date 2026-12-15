import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10842
namespace BoxTrial.TAt10842
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10842` (q1) -/
def floorAt : ℚ := 3/20000
theorem marginAt : BoxMarginAt BoxTrial.T10842.target floorAt :=
  taylorMarginAt BoxTrial.T10842.vb BoxTrial.P10842c.valid (s := BoxTrial.T10842.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10842.target (floorOfK 4000 10842 BoxTrial.T10842.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10842
