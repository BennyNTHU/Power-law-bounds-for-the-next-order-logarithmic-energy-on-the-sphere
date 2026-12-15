import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15931L11
namespace BoxTrial.TLAt15931L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15931L11` (staged quad 8475400354e-15) -/
def floorAt : ℚ := 21/2500000
theorem marginAt : BoxMarginAt BoxTrial.TL15931L11.target floorAt :=
  taylorMarginAt BoxTrial.P15931L11b.valid BoxTrial.P15931L11c.valid (s := BoxTrial.TL15931L11.sc) (by decide +kernel)
end BoxTrial.TLAt15931L11
