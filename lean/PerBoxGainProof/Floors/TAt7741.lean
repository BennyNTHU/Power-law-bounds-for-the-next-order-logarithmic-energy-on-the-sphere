import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7741
namespace BoxTrial.TAt7741
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7741` (q1) -/
def floorAt : ℚ := 23/100000
theorem marginAt : BoxMarginAt BoxTrial.T7741.target floorAt :=
  taylorMarginAt BoxTrial.T7741.vb BoxTrial.P7741c.valid (s := BoxTrial.T7741.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7741.target (floorOfK 4000 7741 BoxTrial.T7741.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7741
