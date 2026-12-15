import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11332L110
namespace BoxTrial.TLAt11332L110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11332L110` (staged quad 17924928519e-15) -/
def floorAt : ℚ := 17/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL11332L110.target floorAt :=
  taylorMarginAt BoxTrial.P11332L110b.valid BoxTrial.P11332L110c.valid (s := BoxTrial.TL11332L110.sc) (by decide +kernel)
end BoxTrial.TLAt11332L110
