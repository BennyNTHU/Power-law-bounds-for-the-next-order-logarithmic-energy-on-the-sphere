import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10622
namespace BoxTrial.TAt10622
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10622` (q1) -/
def floorAt : ℚ := 1/10000
theorem marginAt : BoxMarginAt BoxTrial.T10622.target floorAt :=
  taylorMarginAt BoxTrial.T10622.vb BoxTrial.P10622c.valid (s := BoxTrial.T10622.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10622.target (floorOfK 4000 10622 BoxTrial.T10622.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10622
