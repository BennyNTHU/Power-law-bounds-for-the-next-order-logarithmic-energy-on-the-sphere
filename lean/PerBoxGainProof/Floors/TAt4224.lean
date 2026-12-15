import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R04.T4224
namespace BoxTrial.TAt4224
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T4224` (q1) -/
def floorAt : ℚ := 3/10000
theorem marginAt : BoxMarginAt BoxTrial.T4224.target floorAt :=
  taylorMarginAt BoxTrial.T4224.vb BoxTrial.P4224c.valid (s := BoxTrial.T4224.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T4224.target (floorOfK 4000 4224 BoxTrial.T4224.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt4224
