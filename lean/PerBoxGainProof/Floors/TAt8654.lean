import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8654
namespace BoxTrial.TAt8654
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T8654` (q1) -/
def floorAt : ℚ := 1/4000
theorem marginAt : BoxMarginAt BoxTrial.T8654.target floorAt :=
  taylorMarginAt BoxTrial.T8654.vb BoxTrial.P8654c.valid (s := BoxTrial.T8654.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T8654.target (floorOfK 4000 8654 BoxTrial.T8654.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt8654
