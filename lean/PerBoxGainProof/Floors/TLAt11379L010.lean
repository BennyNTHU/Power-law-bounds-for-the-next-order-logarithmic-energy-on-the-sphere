import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11379L010
namespace BoxTrial.TLAt11379L010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11379L010` (staged quad 3714715654e-15) -/
def floorAt : ℚ := 37/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL11379L010.target floorAt :=
  taylorMarginAt BoxTrial.P11379L010b.valid BoxTrial.P11379L010c.valid (s := BoxTrial.TL11379L010.sc) (by decide +kernel)
end BoxTrial.TLAt11379L010
