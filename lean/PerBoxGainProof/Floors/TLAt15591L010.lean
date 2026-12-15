import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15591L010
namespace BoxTrial.TLAt15591L010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15591L010` (staged quad 5166859949e-15) -/
def floorAt : ℚ := 51/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL15591L010.target floorAt :=
  taylorMarginAt BoxTrial.P15591L010b.valid BoxTrial.P15591L010c.valid (s := BoxTrial.TL15591L010.sc) (by decide +kernel)
end BoxTrial.TLAt15591L010
