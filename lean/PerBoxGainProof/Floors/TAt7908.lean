import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.T7908
namespace BoxTrial.TAt7908
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T7908` (q1) -/
def floorAt : ℚ := 31/100000
theorem marginAt : BoxMarginAt BoxTrial.T7908.target floorAt :=
  taylorMarginAt BoxTrial.T7908.vb BoxTrial.P7908c.valid (s := BoxTrial.T7908.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T7908.target (floorOfK 4000 7908 BoxTrial.T7908.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt7908
