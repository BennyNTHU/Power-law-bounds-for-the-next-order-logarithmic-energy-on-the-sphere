import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13745
namespace BoxTrial.TAt13745
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T13745` (q1) -/
def floorAt : ℚ := 83/1000000
theorem marginAt : BoxMarginAt BoxTrial.T13745.target floorAt :=
  taylorMarginAt BoxTrial.T13745.vb BoxTrial.P13745c.valid (s := BoxTrial.T13745.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T13745.target (floorOfK 4000 13745 BoxTrial.T13745.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt13745
