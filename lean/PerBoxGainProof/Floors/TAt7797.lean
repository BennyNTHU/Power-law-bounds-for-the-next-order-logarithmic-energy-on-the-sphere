import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7797
namespace BoxTrial.TAt7797
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7797` (q1) -/
def floorAt : ℚ := 7/50000
theorem marginAt : BoxMarginAt BoxTrial.T7797.target floorAt :=
  taylorMarginAt BoxTrial.T7797.vb BoxTrial.P7797c.valid (s := BoxTrial.T7797.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7797.target (floorOfK 4000 7797 BoxTrial.T7797.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7797
