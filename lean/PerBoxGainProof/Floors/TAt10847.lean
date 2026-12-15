import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10847
namespace BoxTrial.TAt10847
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10847` (q1) -/
def floorAt : ℚ := 99/1000000
theorem marginAt : BoxMarginAt BoxTrial.T10847.target floorAt :=
  taylorMarginAt BoxTrial.T10847.vb BoxTrial.P10847c.valid (s := BoxTrial.T10847.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10847.target (floorOfK 4000 10847 BoxTrial.T10847.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10847
