import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14707
namespace BoxTrial.TAt14707
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T14707` (q1) -/
def floorAt : ℚ := 33/1000000
theorem marginAt : BoxMarginAt BoxTrial.T14707.target floorAt :=
  taylorMarginAt BoxTrial.T14707.vb BoxTrial.P14707c.valid (s := BoxTrial.T14707.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T14707.target (floorOfK 4000 14707 BoxTrial.T14707.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt14707
