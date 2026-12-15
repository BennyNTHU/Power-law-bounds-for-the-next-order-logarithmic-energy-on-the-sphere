import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14697
namespace BoxTrial.TAt14697
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T14697` (q1) -/
def floorAt : ℚ := 21/500000
theorem marginAt : BoxMarginAt BoxTrial.T14697.target floorAt :=
  taylorMarginAt BoxTrial.T14697.vb BoxTrial.P14697c.valid (s := BoxTrial.T14697.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T14697.target (floorOfK 4000 14697 BoxTrial.T14697.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt14697
