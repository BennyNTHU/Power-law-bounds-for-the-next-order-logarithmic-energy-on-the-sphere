import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.T1635
namespace BoxTrial.TAt1635
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T1635` (q1) -/
def floorAt : ℚ := 21/10000
theorem marginAt : BoxMarginAt BoxTrial.T1635.target floorAt :=
  taylorMarginAt BoxTrial.T1635.vb BoxTrial.P1635c.valid (s := BoxTrial.T1635.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T1635.target (floorOfK 4000 1635 BoxTrial.T1635.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt1635
