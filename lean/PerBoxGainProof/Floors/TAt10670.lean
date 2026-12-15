import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10670
namespace BoxTrial.TAt10670
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T10670` (q1) -/
def floorAt : ℚ := 9/50000
theorem marginAt : BoxMarginAt BoxTrial.T10670.target floorAt :=
  taylorMarginAt BoxTrial.T10670.vb BoxTrial.P10670c.valid (s := BoxTrial.T10670.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T10670.target (floorOfK 4000 10670 BoxTrial.T10670.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt10670
