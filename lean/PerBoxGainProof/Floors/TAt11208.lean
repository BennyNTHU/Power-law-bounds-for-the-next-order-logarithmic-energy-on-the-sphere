import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11208
namespace BoxTrial.TAt11208
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T11208` (q1) -/
def floorAt : ℚ := 1/50000
theorem marginAt : BoxMarginAt BoxTrial.T11208.target floorAt :=
  taylorMarginAt BoxTrial.T11208.vb BoxTrial.P11208c.valid (s := BoxTrial.T11208.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T11208.target (floorOfK 4000 11208 BoxTrial.T11208.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt11208
