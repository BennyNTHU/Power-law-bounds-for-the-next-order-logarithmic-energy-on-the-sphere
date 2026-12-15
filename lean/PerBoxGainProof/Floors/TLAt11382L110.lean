import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11382L110
namespace BoxTrial.TLAt11382L110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11382L110` (staged quad 3116164467e-15) -/
def floorAt : ℚ := 31/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL11382L110.target floorAt :=
  taylorMarginAt BoxTrial.P11382L110b.valid BoxTrial.P11382L110c.valid (s := BoxTrial.TL11382L110.sc) (by decide +kernel)
end BoxTrial.TLAt11382L110
