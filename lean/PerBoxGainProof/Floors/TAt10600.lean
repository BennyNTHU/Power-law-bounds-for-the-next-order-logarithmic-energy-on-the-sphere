import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10600
namespace BoxTrial.TAt10600
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10600` (q1) -/
def floorAt : ℚ := 67/1000000
theorem marginAt : BoxMarginAt BoxTrial.T10600.target floorAt :=
  taylorMarginAt BoxTrial.T10600.vb BoxTrial.P10600c.valid (s := BoxTrial.T10600.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10600.target (floorOfK 4000 10600 BoxTrial.T10600.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10600
