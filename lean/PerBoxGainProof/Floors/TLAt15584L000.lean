import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15584L000
namespace BoxTrial.TLAt15584L000
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15584L000` (staged quad 3618278975e-15) -/
def floorAt : ℚ := 9/2500000
theorem marginAt : BoxMarginAt BoxTrial.TL15584L000.target floorAt :=
  taylorMarginAt BoxTrial.P15584L000b.valid BoxTrial.P15584L000c.valid (s := BoxTrial.TL15584L000.sc) (by decide +kernel)
end BoxTrial.TLAt15584L000
