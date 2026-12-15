import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15619L010
namespace BoxTrial.TLAt15619L010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15619L010` (staged quad 154758216e-15) -/
def floorAt : ℚ := 3/20000000
theorem marginAt : BoxMarginAt BoxTrial.TL15619L010.target floorAt :=
  taylorMarginAt BoxTrial.P15619L010b.valid BoxTrial.P15619L010c.valid (s := BoxTrial.TL15619L010.sc) (by decide +kernel)
end BoxTrial.TLAt15619L010
