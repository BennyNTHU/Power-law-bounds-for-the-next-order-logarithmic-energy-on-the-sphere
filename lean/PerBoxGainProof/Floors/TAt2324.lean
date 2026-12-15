import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.T2324
namespace BoxTrial.TAt2324
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T2324` (q1) -/
def floorAt : ℚ := 3/250
theorem marginAt : BoxMarginAt BoxTrial.T2324.target floorAt :=
  taylorMarginAt BoxTrial.T2324.vb BoxTrial.P2324c.valid (s := BoxTrial.T2324.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T2324.target (floorOfK 4000 2324 BoxTrial.T2324.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt2324
