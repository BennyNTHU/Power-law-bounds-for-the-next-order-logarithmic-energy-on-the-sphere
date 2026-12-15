import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.T1821
namespace BoxTrial.TAt1821
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T1821` (q1) -/
def floorAt : ℚ := 11/10000
theorem marginAt : BoxMarginAt BoxTrial.T1821.target floorAt :=
  taylorMarginAt BoxTrial.T1821.vb BoxTrial.P1821c.valid (s := BoxTrial.T1821.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T1821.target (floorOfK 4000 1821 BoxTrial.T1821.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt1821
