import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10623
namespace BoxTrial.TAt10623
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10623` (q1) -/
def floorAt : ℚ := 11/200000
theorem marginAt : BoxMarginAt BoxTrial.T10623.target floorAt :=
  taylorMarginAt BoxTrial.T10623.vb BoxTrial.P10623c.valid (s := BoxTrial.T10623.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10623.target (floorOfK 4000 10623 BoxTrial.T10623.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10623
