import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15951L000
namespace BoxTrial.TLAt15951L000
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15951L000` (staged quad 5889173407e-15) -/
def floorAt : ℚ := 29/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL15951L000.target floorAt :=
  taylorMarginAt BoxTrial.P15951L000b.valid BoxTrial.P15951L000c.valid (s := BoxTrial.TL15951L000.sc) (by decide +kernel)
end BoxTrial.TLAt15951L000
