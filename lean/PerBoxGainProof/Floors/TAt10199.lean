import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10199
namespace BoxTrial.TAt10199
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10199` (q1) -/
def floorAt : ℚ := 3/25000
theorem marginAt : BoxMarginAt BoxTrial.T10199.target floorAt :=
  taylorMarginAt BoxTrial.T10199.vb BoxTrial.P10199c.valid (s := BoxTrial.T10199.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10199.target (floorOfK 4000 10199 BoxTrial.T10199.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10199
