import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7842
namespace BoxTrial.TAt7842
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7842` (q1) -/
def floorAt : ℚ := 1/6250
theorem marginAt : BoxMarginAt BoxTrial.T7842.target floorAt :=
  taylorMarginAt BoxTrial.T7842.vb BoxTrial.P7842c.valid (s := BoxTrial.T7842.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7842.target (floorOfK 4000 7842 BoxTrial.T7842.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7842
