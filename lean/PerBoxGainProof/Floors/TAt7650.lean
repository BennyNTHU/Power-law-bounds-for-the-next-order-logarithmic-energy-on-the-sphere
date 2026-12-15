import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7650
namespace BoxTrial.TAt7650
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7650` (q1) -/
def floorAt : ℚ := 23/100000
theorem marginAt : BoxMarginAt BoxTrial.T7650.target floorAt :=
  taylorMarginAt BoxTrial.T7650.vb BoxTrial.P7650c.valid (s := BoxTrial.T7650.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7650.target (floorOfK 4000 7650 BoxTrial.T7650.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7650
