import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10818
namespace BoxTrial.TAt10818
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10818` (q1) -/
def floorAt : ℚ := 9/125000
theorem marginAt : BoxMarginAt BoxTrial.T10818.target floorAt :=
  taylorMarginAt BoxTrial.T10818.vb BoxTrial.P10818c.valid (s := BoxTrial.T10818.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10818.target (floorOfK 4000 10818 BoxTrial.T10818.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10818
