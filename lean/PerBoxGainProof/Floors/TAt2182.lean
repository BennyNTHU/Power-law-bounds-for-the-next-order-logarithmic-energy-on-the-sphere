import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.T2182
namespace BoxTrial.TAt2182
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T2182` (q1) -/
def floorAt : ℚ := 3/400
theorem marginAt : BoxMarginAt BoxTrial.T2182.target floorAt :=
  taylorMarginAt BoxTrial.T2182.vb BoxTrial.P2182c.valid (s := BoxTrial.T2182.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T2182.target (floorOfK 4000 2182 BoxTrial.T2182.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt2182
