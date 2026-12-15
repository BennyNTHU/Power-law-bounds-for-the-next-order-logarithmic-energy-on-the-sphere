import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10940
namespace BoxTrial.TAt10940
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10940` (q1) -/
def floorAt : ℚ := 1/6250
theorem marginAt : BoxMarginAt BoxTrial.T10940.target floorAt :=
  taylorMarginAt BoxTrial.T10940.vb BoxTrial.P10940c.valid (s := BoxTrial.T10940.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10940.target (floorOfK 4000 10940 BoxTrial.T10940.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10940
