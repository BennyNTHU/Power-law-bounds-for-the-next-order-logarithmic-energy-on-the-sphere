import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7927
namespace BoxTrial.TAt7927
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7927` (q1) -/
def floorAt : ℚ := 3/12500
theorem marginAt : BoxMarginAt BoxTrial.T7927.target floorAt :=
  taylorMarginAt BoxTrial.T7927.vb BoxTrial.P7927c.valid (s := BoxTrial.T7927.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7927.target (floorOfK 4000 7927 BoxTrial.T7927.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7927
