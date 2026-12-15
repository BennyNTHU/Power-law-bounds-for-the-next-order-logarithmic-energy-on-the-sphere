import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.T1826
namespace BoxTrial.TAt1826
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T1826` (q1) -/
def floorAt : ℚ := 43/10000
theorem marginAt : BoxMarginAt BoxTrial.T1826.target floorAt :=
  taylorMarginAt BoxTrial.T1826.vb BoxTrial.P1826c.valid (s := BoxTrial.T1826.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T1826.target (floorOfK 4000 1826 BoxTrial.T1826.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt1826
