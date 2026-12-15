import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15911L010
namespace BoxTrial.TLAt15911L010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15911L010` (staged quad 195849774e-15) -/
def floorAt : ℚ := 19/100000000
theorem marginAt : BoxMarginAt BoxTrial.TL15911L010.target floorAt :=
  taylorMarginAt BoxTrial.P15911L010b.valid BoxTrial.P15911L010c.valid (s := BoxTrial.TL15911L010.sc) (by decide +kernel)
end BoxTrial.TLAt15911L010
