import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10782
namespace BoxTrial.TAt10782
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10782` (q1) -/
def floorAt : ℚ := 3/20000
theorem marginAt : BoxMarginAt BoxTrial.T10782.target floorAt :=
  taylorMarginAt BoxTrial.T10782.vb BoxTrial.P10782c.valid (s := BoxTrial.T10782.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10782.target (floorOfK 4000 10782 BoxTrial.T10782.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10782
