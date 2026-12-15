import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11343L1
namespace BoxTrial.TLAt11343L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11343L1` (staged quad 11736972880e-15) -/
def floorAt : ℚ := 11/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL11343L1.target floorAt :=
  taylorMarginAt BoxTrial.P11343L1b.valid BoxTrial.P11343L1c.valid (s := BoxTrial.TL11343L1.sc) (by decide +kernel)
end BoxTrial.TLAt11343L1
