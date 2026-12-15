import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10612
namespace BoxTrial.TAt10612
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10612` (q1) -/
def floorAt : ℚ := 39/1000000
theorem marginAt : BoxMarginAt BoxTrial.T10612.target floorAt :=
  taylorMarginAt BoxTrial.T10612.vb BoxTrial.P10612c.valid (s := BoxTrial.T10612.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10612.target (floorOfK 4000 10612 BoxTrial.T10612.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10612
