import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15584L010
namespace BoxTrial.TLAt15584L010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15584L010` (staged quad 3779828618e-15) -/
def floorAt : ℚ := 37/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL15584L010.target floorAt :=
  taylorMarginAt BoxTrial.P15584L010b.valid BoxTrial.P15584L010c.valid (s := BoxTrial.TL15584L010.sc) (by decide +kernel)
end BoxTrial.TLAt15584L010
