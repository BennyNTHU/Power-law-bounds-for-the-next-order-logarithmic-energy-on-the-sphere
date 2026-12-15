import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7654
namespace BoxTrial.TAt7654
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7654` (q1) -/
def floorAt : ℚ := 7/20000
theorem marginAt : BoxMarginAt BoxTrial.T7654.target floorAt :=
  taylorMarginAt BoxTrial.T7654.vb BoxTrial.P7654c.valid (s := BoxTrial.T7654.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7654.target (floorOfK 4000 7654 BoxTrial.T7654.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7654
