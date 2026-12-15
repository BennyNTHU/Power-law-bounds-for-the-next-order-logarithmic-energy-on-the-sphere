import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7835
namespace BoxTrial.TAt7835
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7835` (q1) -/
def floorAt : ℚ := 17/100000
theorem marginAt : BoxMarginAt BoxTrial.T7835.target floorAt :=
  taylorMarginAt BoxTrial.T7835.vb BoxTrial.P7835c.valid (s := BoxTrial.T7835.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7835.target (floorOfK 4000 7835 BoxTrial.T7835.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7835
