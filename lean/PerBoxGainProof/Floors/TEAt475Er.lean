import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.SplitBoxes.TE475Er
namespace BoxTrial.TEAt475Er
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TE475Er` (staged quad 65092648683295e-15) -/
def floorAt : ℚ := 13/200
theorem marginAt : BoxMarginAt BoxTrial.TE475Er.target floorAt :=
  taylorMarginAt BoxTrial.PE475Erb.valid BoxTrial.PE475Erc.valid (s := BoxTrial.TE475Er.sc) (by decide +kernel)
end BoxTrial.TEAt475Er
