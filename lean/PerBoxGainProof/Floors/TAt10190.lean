import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10190
namespace BoxTrial.TAt10190
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10190` (q1) -/
def floorAt : ℚ := 27/100000
theorem marginAt : BoxMarginAt BoxTrial.T10190.target floorAt :=
  taylorMarginAt BoxTrial.T10190.vb BoxTrial.P10190c.valid (s := BoxTrial.T10190.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10190.target (floorOfK 4000 10190 BoxTrial.T10190.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10190
