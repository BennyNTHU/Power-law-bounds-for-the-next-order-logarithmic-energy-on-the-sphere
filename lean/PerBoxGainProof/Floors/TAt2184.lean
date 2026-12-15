import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.T2184
namespace BoxTrial.TAt2184
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T2184` (q1) -/
def floorAt : ℚ := 3/400
theorem marginAt : BoxMarginAt BoxTrial.T2184.target floorAt :=
  taylorMarginAt BoxTrial.T2184.vb BoxTrial.P2184c.valid (s := BoxTrial.T2184.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T2184.target (floorOfK 4000 2184 BoxTrial.T2184.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt2184
