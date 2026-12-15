import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.SplitBoxes.TE15852Er
namespace BoxTrial.TEAt15852Er
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TE15852Er` (staged quad 548634e-15) -/
def floorAt : ℚ := 27/50000000000
theorem marginAt : BoxMarginAt BoxTrial.TE15852Er.target floorAt :=
  taylorMarginAt BoxTrial.PE15852Erb.valid BoxTrial.PE15852Erc.valid (s := BoxTrial.TE15852Er.sc) (by decide +kernel)
end BoxTrial.TEAt15852Er
