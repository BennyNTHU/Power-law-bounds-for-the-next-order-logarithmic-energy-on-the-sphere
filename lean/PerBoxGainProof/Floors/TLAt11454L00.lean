import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11454L00
namespace BoxTrial.TLAt11454L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11454L00` (staged quad 11217605133e-15) -/
def floorAt : ℚ := 11/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL11454L00.target floorAt :=
  taylorMarginAt BoxTrial.P11454L00b.valid BoxTrial.P11454L00c.valid (s := BoxTrial.TL11454L00.sc) (by decide +kernel)
end BoxTrial.TLAt11454L00
