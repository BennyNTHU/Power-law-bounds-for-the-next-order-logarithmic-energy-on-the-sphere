import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.SplitBoxes.TE15648Er
namespace BoxTrial.TEAt15648Er
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TE15648Er` (staged quad 125272629e-15) -/
def floorAt : ℚ := 3/25000000
theorem marginAt : BoxMarginAt BoxTrial.TE15648Er.target floorAt :=
  taylorMarginAt BoxTrial.PE15648Erb.valid BoxTrial.PE15648Erc.valid (s := BoxTrial.TE15648Er.sc) (by decide +kernel)
end BoxTrial.TEAt15648Er
