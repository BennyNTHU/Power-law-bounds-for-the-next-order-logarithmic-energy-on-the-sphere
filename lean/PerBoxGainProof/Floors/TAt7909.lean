import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7909
namespace BoxTrial.TAt7909
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7909` (q1) -/
def floorAt : ℚ := 11/50000
theorem marginAt : BoxMarginAt BoxTrial.T7909.target floorAt :=
  taylorMarginAt BoxTrial.T7909.vb BoxTrial.P7909c.valid (s := BoxTrial.T7909.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7909.target (floorOfK 4000 7909 BoxTrial.T7909.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7909
