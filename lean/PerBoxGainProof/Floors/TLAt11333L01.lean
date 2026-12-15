import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11333L01
namespace BoxTrial.TLAt11333L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11333L01` (staged quad 29247243250e-15) -/
def floorAt : ℚ := 29/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL11333L01.target floorAt :=
  taylorMarginAt BoxTrial.P11333L01b.valid BoxTrial.P11333L01c.valid (s := BoxTrial.TL11333L01.sc) (by decide +kernel)
end BoxTrial.TLAt11333L01
