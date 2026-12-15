import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.T2522
namespace BoxTrial.TAt2522
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `T2522` (q1) -/
def floorAt : ℚ := 11/10000
theorem marginAt : BoxMarginAt BoxTrial.T2522.target floorAt :=
  taylorMarginAt BoxTrial.T2522.vb BoxTrial.P2522c.valid (s := BoxTrial.T2522.sc) (by decide +kernel)
theorem marginK : BoxMarginAt BoxTrial.T2522.target (floorOfK 4000 2522 BoxTrial.T2522.target) :=
  boxMarginAt_mono marginAt (by decide +kernel)
end BoxTrial.TAt2522
