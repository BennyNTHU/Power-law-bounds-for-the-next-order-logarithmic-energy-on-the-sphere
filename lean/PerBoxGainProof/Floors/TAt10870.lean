import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10870
namespace BoxTrial.TAt10870
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10870` (q1) -/
def floorAt : ℚ := 79/1000000
theorem marginAt : BoxMarginAt BoxTrial.T10870.target floorAt :=
  taylorMarginAt BoxTrial.T10870.vb BoxTrial.P10870c.valid (s := BoxTrial.T10870.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10870.target (floorOfK 4000 10870 BoxTrial.T10870.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10870
