import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15683L11
namespace BoxTrial.TLAt15683L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15683L11` (staged quad 3668093718e-15) -/
def floorAt : ℚ := 9/2500000
theorem marginAt : BoxMarginAt BoxTrial.TL15683L11.target floorAt :=
  taylorMarginAt BoxTrial.P15683L11b.valid BoxTrial.P15683L11c.valid (s := BoxTrial.TL15683L11.sc) (by decide +kernel)
end BoxTrial.TLAt15683L11
