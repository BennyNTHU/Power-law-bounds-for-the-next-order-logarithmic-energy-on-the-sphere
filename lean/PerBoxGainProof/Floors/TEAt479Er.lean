import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.SplitBoxes.TE479Er
namespace BoxTrial.TEAt479Er
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TE479Er` (staged quad 63000677254929e-15) -/
def floorAt : ℚ := 63/1000
theorem marginAt : BoxMarginAt BoxTrial.TE479Er.target floorAt :=
  taylorMarginAt BoxTrial.PE479Erb.valid BoxTrial.PE479Erc.valid (s := BoxTrial.TE479Er.sc) (by decide +kernel)
end BoxTrial.TEAt479Er
