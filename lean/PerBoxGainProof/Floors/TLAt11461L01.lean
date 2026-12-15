import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11461L01
namespace BoxTrial.TLAt11461L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11461L01` (staged quad 9758441709e-15) -/
def floorAt : ℚ := 97/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL11461L01.target floorAt :=
  taylorMarginAt BoxTrial.P11461L01b.valid BoxTrial.P11461L01c.valid (s := BoxTrial.TL11461L01.sc) (by decide +kernel)
end BoxTrial.TLAt11461L01
