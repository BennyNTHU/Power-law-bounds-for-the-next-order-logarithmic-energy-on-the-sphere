import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.SplitBoxes.TE504Er
namespace BoxTrial.TEAt504Er
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TE504Er` (staged quad 63735047681295e-15) -/
def floorAt : ℚ := 63/1000
theorem marginAt : BoxMarginAt BoxTrial.TE504Er.target floorAt :=
  taylorMarginAt BoxTrial.PE504Erb.valid BoxTrial.PE504Erc.valid (s := BoxTrial.TE504Er.sc) (by decide +kernel)
end BoxTrial.TEAt504Er
