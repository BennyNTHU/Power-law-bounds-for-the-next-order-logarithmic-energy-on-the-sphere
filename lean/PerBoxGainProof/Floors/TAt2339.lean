import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.T2339
namespace BoxTrial.TAt2339
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T2339` (q1) -/
def floorAt : ℚ := 6/625
theorem marginAt : BoxMarginAt BoxTrial.T2339.target floorAt :=
  taylorMarginAt BoxTrial.T2339.vb BoxTrial.P2339c.valid (s := BoxTrial.T2339.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T2339.target (floorOfK 4000 2339 BoxTrial.T2339.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt2339
