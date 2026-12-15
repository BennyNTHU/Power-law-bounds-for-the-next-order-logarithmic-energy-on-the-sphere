import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11333L110
namespace BoxTrial.TLAt11333L110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11333L110` (staged quad 20863688199e-15) -/
def floorAt : ℚ := 1/50000
theorem marginAt : BoxMarginAt BoxTrial.TL11333L110.target floorAt :=
  taylorMarginAt BoxTrial.P11333L110b.valid BoxTrial.P11333L110c.valid (s := BoxTrial.TL11333L110.sc) (by decide +kernel)
end BoxTrial.TLAt11333L110
