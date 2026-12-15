import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10630
namespace BoxTrial.TAt10630
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10630` (q1) -/
def floorAt : ℚ := 49/10000000
theorem marginAt : BoxMarginAt BoxTrial.T10630.target floorAt :=
  taylorMarginAt BoxTrial.T10630.vb BoxTrial.P10630c.valid (s := BoxTrial.T10630.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10630.target (floorOfK 4000 10630 BoxTrial.T10630.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10630
