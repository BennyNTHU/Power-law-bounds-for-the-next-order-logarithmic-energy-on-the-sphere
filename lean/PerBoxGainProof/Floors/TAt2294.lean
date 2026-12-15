import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.T2294
namespace BoxTrial.TAt2294
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T2294` (q1) -/
def floorAt : ℚ := 11/1000
theorem marginAt : BoxMarginAt BoxTrial.T2294.target floorAt :=
  taylorMarginAt BoxTrial.T2294.vb BoxTrial.P2294c.valid (s := BoxTrial.T2294.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T2294.target (floorOfK 4000 2294 BoxTrial.T2294.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt2294
