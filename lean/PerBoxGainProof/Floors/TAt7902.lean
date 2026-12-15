import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7902
namespace BoxTrial.TAt7902
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7902` (q1) -/
def floorAt : ℚ := 3/12500
theorem marginAt : BoxMarginAt BoxTrial.T7902.target floorAt :=
  taylorMarginAt BoxTrial.T7902.vb BoxTrial.P7902c.valid (s := BoxTrial.T7902.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7902.target (floorOfK 4000 7902 BoxTrial.T7902.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7902
