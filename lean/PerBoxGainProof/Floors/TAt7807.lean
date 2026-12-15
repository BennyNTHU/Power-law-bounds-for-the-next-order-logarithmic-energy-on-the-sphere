import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7807
namespace BoxTrial.TAt7807
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7807` (q1) -/
def floorAt : ℚ := 31/100000
theorem marginAt : BoxMarginAt BoxTrial.T7807.target floorAt :=
  taylorMarginAt BoxTrial.T7807.vb BoxTrial.P7807c.valid (s := BoxTrial.T7807.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7807.target (floorOfK 4000 7807 BoxTrial.T7807.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7807
