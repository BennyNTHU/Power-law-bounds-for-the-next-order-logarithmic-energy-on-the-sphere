import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10646
namespace BoxTrial.TAt10646
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10646` (q1) -/
def floorAt : ℚ := 19/100000
theorem marginAt : BoxMarginAt BoxTrial.T10646.target floorAt :=
  taylorMarginAt BoxTrial.T10646.vb BoxTrial.P10646c.valid (s := BoxTrial.T10646.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10646.target (floorOfK 4000 10646 BoxTrial.T10646.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10646
