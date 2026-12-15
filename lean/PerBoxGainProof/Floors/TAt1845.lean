import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.T1845
namespace BoxTrial.TAt1845
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T1845` (q1) -/
def floorAt : ℚ := 41/5000
theorem marginAt : BoxMarginAt BoxTrial.T1845.target floorAt :=
  taylorMarginAt BoxTrial.T1845.vb BoxTrial.P1845c.valid (s := BoxTrial.T1845.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T1845.target (floorOfK 4000 1845 BoxTrial.T1845.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt1845
