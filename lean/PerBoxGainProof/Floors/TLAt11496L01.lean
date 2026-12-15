import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11496L01
namespace BoxTrial.TLAt11496L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11496L01` (staged quad 2398470436e-15) -/
def floorAt : ℚ := 23/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL11496L01.target floorAt :=
  taylorMarginAt BoxTrial.P11496L01b.valid BoxTrial.P11496L01c.valid (s := BoxTrial.TL11496L01.sc) (by decide +kernel)
end BoxTrial.TLAt11496L01
