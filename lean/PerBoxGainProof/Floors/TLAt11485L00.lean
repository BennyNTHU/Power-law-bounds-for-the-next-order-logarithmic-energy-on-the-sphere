import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11485L00
namespace BoxTrial.TLAt11485L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11485L00` (staged quad 2305076708e-15) -/
def floorAt : ℚ := 23/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL11485L00.target floorAt :=
  taylorMarginAt BoxTrial.P11485L00b.valid BoxTrial.P11485L00c.valid (s := BoxTrial.TL11485L00.sc) (by decide +kernel)
end BoxTrial.TLAt11485L00
