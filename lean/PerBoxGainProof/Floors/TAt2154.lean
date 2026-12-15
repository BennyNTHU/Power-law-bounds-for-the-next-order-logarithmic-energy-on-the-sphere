import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.T2154
namespace BoxTrial.TAt2154
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T2154` (q1) -/
def floorAt : ℚ := 37/5000
theorem marginAt : BoxMarginAt BoxTrial.T2154.target floorAt :=
  taylorMarginAt BoxTrial.T2154.vb BoxTrial.P2154c.valid (s := BoxTrial.T2154.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T2154.target (floorOfK 4000 2154 BoxTrial.T2154.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt2154
