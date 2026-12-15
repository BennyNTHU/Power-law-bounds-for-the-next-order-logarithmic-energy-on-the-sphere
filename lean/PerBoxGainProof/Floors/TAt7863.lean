import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7863
namespace BoxTrial.TAt7863
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7863` (q1) -/
def floorAt : ℚ := 1/5000
theorem marginAt : BoxMarginAt BoxTrial.T7863.target floorAt :=
  taylorMarginAt BoxTrial.T7863.vb BoxTrial.P7863c.valid (s := BoxTrial.T7863.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7863.target (floorOfK 4000 7863 BoxTrial.T7863.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7863
