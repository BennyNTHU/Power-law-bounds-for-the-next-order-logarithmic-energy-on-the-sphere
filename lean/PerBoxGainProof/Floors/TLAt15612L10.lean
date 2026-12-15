import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15612L10
namespace BoxTrial.TLAt15612L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15612L10` (staged quad 975571871e-15) -/
def floorAt : ℚ := 97/100000000
theorem marginAt : BoxMarginAt BoxTrial.TL15612L10.target floorAt :=
  taylorMarginAt BoxTrial.P15612L10b.valid BoxTrial.P15612L10c.valid (s := BoxTrial.TL15612L10.sc) (by decide +kernel)
end BoxTrial.TLAt15612L10
