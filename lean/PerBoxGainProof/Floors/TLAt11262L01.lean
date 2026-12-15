import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11262L01
namespace BoxTrial.TLAt11262L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11262L01` (staged quad 45789647683e-15) -/
def floorAt : ℚ := 9/200000
theorem marginAt : BoxMarginAt BoxTrial.TL11262L01.target floorAt :=
  taylorMarginAt BoxTrial.P11262L01b.valid BoxTrial.P11262L01c.valid (s := BoxTrial.TL11262L01.sc) (by decide +kernel)
end BoxTrial.TLAt11262L01
