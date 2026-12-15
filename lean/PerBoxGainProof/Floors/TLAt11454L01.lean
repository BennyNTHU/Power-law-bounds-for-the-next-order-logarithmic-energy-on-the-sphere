import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11454L01
namespace BoxTrial.TLAt11454L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11454L01` (staged quad 9933784683e-15) -/
def floorAt : ℚ := 99/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL11454L01.target floorAt :=
  taylorMarginAt BoxTrial.P11454L01b.valid BoxTrial.P11454L01c.valid (s := BoxTrial.TL11454L01.sc) (by decide +kernel)
end BoxTrial.TLAt11454L01
