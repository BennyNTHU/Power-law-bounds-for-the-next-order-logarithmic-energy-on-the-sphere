import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10763
namespace BoxTrial.TAt10763
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10763` (q1) -/
def floorAt : ℚ := 13/250000
theorem marginAt : BoxMarginAt BoxTrial.T10763.target floorAt :=
  taylorMarginAt BoxTrial.T10763.vb BoxTrial.P10763c.valid (s := BoxTrial.T10763.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10763.target (floorOfK 4000 10763 BoxTrial.T10763.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10763
