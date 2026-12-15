import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.SplitBoxes.TE15855Er
namespace BoxTrial.TEAt15855Er
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TE15855Er` (staged quad 989149e-15) -/
def floorAt : ℚ := 49/50000000000
theorem marginAt : BoxMarginAt BoxTrial.TE15855Er.target floorAt :=
  taylorMarginAt BoxTrial.PE15855Erb.valid BoxTrial.PE15855Erc.valid (s := BoxTrial.TE15855Er.sc) (by decide +kernel)
end BoxTrial.TEAt15855Er
