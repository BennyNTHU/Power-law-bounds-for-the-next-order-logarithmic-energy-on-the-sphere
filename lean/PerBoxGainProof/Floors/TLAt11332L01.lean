import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11332L01
namespace BoxTrial.TLAt11332L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11332L01` (staged quad 26321559865e-15) -/
def floorAt : ℚ := 13/500000
theorem marginAt : BoxMarginAt BoxTrial.TL11332L01.target floorAt :=
  taylorMarginAt BoxTrial.P11332L01b.valid BoxTrial.P11332L01c.valid (s := BoxTrial.TL11332L01.sc) (by decide +kernel)
end BoxTrial.TLAt11332L01
