import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.T2627
namespace BoxTrial.TAt2627
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T2627` (q1) -/
def floorAt : ℚ := 31/10000
theorem marginAt : BoxMarginAt BoxTrial.T2627.target floorAt :=
  taylorMarginAt BoxTrial.T2627.vb BoxTrial.P2627c.valid (s := BoxTrial.T2627.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T2627.target (floorOfK 4000 2627 BoxTrial.T2627.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt2627
