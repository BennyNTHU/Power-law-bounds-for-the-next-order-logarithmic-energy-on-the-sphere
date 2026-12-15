import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13472
namespace BoxTrial.TAt13472
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13472` (q1) -/
def floorAt : ℚ := 61/100000
theorem marginAt : BoxMarginAt BoxTrial.T13472.target floorAt :=
  taylorMarginAt BoxTrial.T13472.vb BoxTrial.P13472c.valid (s := BoxTrial.T13472.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13472.target (floorOfK 4000 13472 BoxTrial.T13472.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13472
