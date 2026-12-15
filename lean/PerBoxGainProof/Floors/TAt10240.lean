import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10240
namespace BoxTrial.TAt10240
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10240` (q1) -/
def floorAt : ℚ := 27/100000
theorem marginAt : BoxMarginAt BoxTrial.T10240.target floorAt :=
  taylorMarginAt BoxTrial.T10240.vb BoxTrial.P10240c.valid (s := BoxTrial.T10240.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10240.target (floorOfK 4000 10240 BoxTrial.T10240.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10240
