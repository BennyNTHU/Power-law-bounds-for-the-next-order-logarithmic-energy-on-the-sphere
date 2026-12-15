import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13711
namespace BoxTrial.TAt13711
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13711` (q1) -/
def floorAt : ℚ := 1/10000
theorem marginAt : BoxMarginAt BoxTrial.T13711.target floorAt :=
  taylorMarginAt BoxTrial.T13711.vb BoxTrial.P13711c.valid (s := BoxTrial.T13711.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13711.target (floorOfK 4000 13711 BoxTrial.T13711.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13711
