import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7671
namespace BoxTrial.TAt7671
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7671` (q1) -/
def floorAt : ℚ := 13/50000
theorem marginAt : BoxMarginAt BoxTrial.T7671.target floorAt :=
  taylorMarginAt BoxTrial.T7671.vb BoxTrial.P7671c.valid (s := BoxTrial.T7671.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7671.target (floorOfK 4000 7671 BoxTrial.T7671.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7671
