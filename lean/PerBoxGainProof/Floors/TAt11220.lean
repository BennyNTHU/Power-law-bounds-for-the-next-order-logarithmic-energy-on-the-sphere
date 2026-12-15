import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11220
namespace BoxTrial.TAt11220
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T11220` (q1) -/
def floorAt : ℚ := 3/62500
theorem marginAt : BoxMarginAt BoxTrial.T11220.target floorAt :=
  taylorMarginAt BoxTrial.T11220.vb BoxTrial.P11220c.valid (s := BoxTrial.T11220.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T11220.target (floorOfK 4000 11220 BoxTrial.T11220.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt11220
