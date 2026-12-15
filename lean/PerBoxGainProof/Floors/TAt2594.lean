import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.T2594
namespace BoxTrial.TAt2594
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T2594` (q1) -/
def floorAt : ℚ := 77/100000
theorem marginAt : BoxMarginAt BoxTrial.T2594.target floorAt :=
  taylorMarginAt BoxTrial.T2594.vb BoxTrial.P2594c.valid (s := BoxTrial.T2594.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T2594.target (floorOfK 4000 2594 BoxTrial.T2594.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt2594
