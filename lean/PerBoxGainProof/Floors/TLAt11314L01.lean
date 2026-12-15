import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11314L01
namespace BoxTrial.TLAt11314L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11314L01` (staged quad 23788786209e-15) -/
def floorAt : ℚ := 23/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL11314L01.target floorAt :=
  taylorMarginAt BoxTrial.P11314L01b.valid BoxTrial.P11314L01c.valid (s := BoxTrial.TL11314L01.sc) (by decide +kernel)
end BoxTrial.TLAt11314L01
