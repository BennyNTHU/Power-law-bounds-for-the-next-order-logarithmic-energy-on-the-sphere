import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14690
namespace BoxTrial.TAt14690
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T14690` (q1) -/
def floorAt : ℚ := 11/200000
theorem marginAt : BoxMarginAt BoxTrial.T14690.target floorAt :=
  taylorMarginAt BoxTrial.T14690.vb BoxTrial.P14690c.valid (s := BoxTrial.T14690.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T14690.target (floorOfK 4000 14690 BoxTrial.T14690.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt14690
