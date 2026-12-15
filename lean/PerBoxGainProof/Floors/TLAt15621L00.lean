import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15621L00
namespace BoxTrial.TLAt15621L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15621L00` (staged quad 1114964686e-15) -/
def floorAt : ℚ := 11/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL15621L00.target floorAt :=
  taylorMarginAt BoxTrial.P15621L00b.valid BoxTrial.P15621L00c.valid (s := BoxTrial.TL15621L00.sc) (by decide +kernel)
end BoxTrial.TLAt15621L00
