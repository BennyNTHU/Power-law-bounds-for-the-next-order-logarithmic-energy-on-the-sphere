import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8731
namespace BoxTrial.TAt8731
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8731` (q1) -/
def floorAt : ℚ := 7/25000
theorem marginAt : BoxMarginAt BoxTrial.T8731.target floorAt :=
  taylorMarginAt BoxTrial.T8731.vb BoxTrial.P8731c.valid (s := BoxTrial.T8731.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8731.target (floorOfK 4000 8731 BoxTrial.T8731.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8731
