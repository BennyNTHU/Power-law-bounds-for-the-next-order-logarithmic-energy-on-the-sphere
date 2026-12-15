import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.SplitBoxes.TE483Er
namespace BoxTrial.TEAt483Er
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TE483Er` (staged quad 71505788951736e-15) -/
def floorAt : ℚ := 71/1000
theorem marginAt : BoxMarginAt BoxTrial.TE483Er.target floorAt :=
  taylorMarginAt BoxTrial.PE483Erb.valid BoxTrial.PE483Erc.valid (s := BoxTrial.TE483Er.sc) (by decide +kernel)
end BoxTrial.TEAt483Er
