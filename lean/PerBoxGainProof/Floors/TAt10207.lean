import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10207
namespace BoxTrial.TAt10207
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10207` (q1) -/
def floorAt : ℚ := 11/50000
theorem marginAt : BoxMarginAt BoxTrial.T10207.target floorAt :=
  taylorMarginAt BoxTrial.T10207.vb BoxTrial.P10207c.valid (s := BoxTrial.T10207.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10207.target (floorOfK 4000 10207 BoxTrial.T10207.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10207
