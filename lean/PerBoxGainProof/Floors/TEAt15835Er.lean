import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.SplitBoxes.TE15835Er
namespace BoxTrial.TEAt15835Er
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TE15835Er` (staged quad 21319203e-15) -/
def floorAt : ℚ := 21/1000000000
theorem marginAt : BoxMarginAt BoxTrial.TE15835Er.target floorAt :=
  taylorMarginAt BoxTrial.PE15835Erb.valid BoxTrial.PE15835Erc.valid (s := BoxTrial.TE15835Er.sc) (by decide +kernel)
end BoxTrial.TEAt15835Er
