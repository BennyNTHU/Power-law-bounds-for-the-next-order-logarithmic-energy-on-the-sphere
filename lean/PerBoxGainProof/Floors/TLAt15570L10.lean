import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15570L10
namespace BoxTrial.TLAt15570L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15570L10` (staged quad 3521643357e-15) -/
def floorAt : ℚ := 7/2000000
theorem marginAt : BoxMarginAt BoxTrial.TL15570L10.target floorAt :=
  taylorMarginAt BoxTrial.P15570L10b.valid BoxTrial.P15570L10c.valid (s := BoxTrial.TL15570L10.sc) (by decide +kernel)
end BoxTrial.TLAt15570L10
