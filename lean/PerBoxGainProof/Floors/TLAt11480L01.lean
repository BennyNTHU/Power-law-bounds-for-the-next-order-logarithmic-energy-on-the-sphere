import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11480L01
namespace BoxTrial.TLAt11480L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11480L01` (staged quad 6477578181e-15) -/
def floorAt : ℚ := 1/156250
theorem marginAt : BoxMarginAt BoxTrial.TL11480L01.target floorAt :=
  taylorMarginAt BoxTrial.P11480L01b.valid BoxTrial.P11480L01c.valid (s := BoxTrial.TL11480L01.sc) (by decide +kernel)
end BoxTrial.TLAt11480L01
