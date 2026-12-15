import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15660L010
namespace BoxTrial.TLAt15660L010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15660L010` (staged quad 205030359e-15) -/
def floorAt : ℚ := 1/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL15660L010.target floorAt :=
  taylorMarginAt BoxTrial.P15660L010b.valid BoxTrial.P15660L010c.valid (s := BoxTrial.TL15660L010.sc) (by decide +kernel)
end BoxTrial.TLAt15660L010
