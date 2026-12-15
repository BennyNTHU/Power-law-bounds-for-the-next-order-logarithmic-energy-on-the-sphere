import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10708
namespace BoxTrial.TAt10708
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10708` (q1) -/
def floorAt : ℚ := 3/10000
theorem marginAt : BoxMarginAt BoxTrial.T10708.target floorAt :=
  taylorMarginAt BoxTrial.T10708.vb BoxTrial.P10708c.valid (s := BoxTrial.T10708.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10708.target (floorOfK 4000 10708 BoxTrial.T10708.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10708
