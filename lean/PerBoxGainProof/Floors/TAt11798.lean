import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11798
namespace BoxTrial.TAt11798
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T11798` (q1) -/
def floorAt : ℚ := 9/50000
theorem marginAt : BoxMarginAt BoxTrial.T11798.target floorAt :=
  taylorMarginAt BoxTrial.T11798.vb BoxTrial.P11798c.valid (s := BoxTrial.T11798.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T11798.target (floorOfK 4000 11798 BoxTrial.T11798.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt11798
