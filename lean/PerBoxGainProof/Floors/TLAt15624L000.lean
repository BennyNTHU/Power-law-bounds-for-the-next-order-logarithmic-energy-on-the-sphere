import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15624L000
namespace BoxTrial.TLAt15624L000
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15624L000` (staged quad 3281002858e-15) -/
def floorAt : ℚ := 1/312500
theorem marginAt : BoxMarginAt BoxTrial.TL15624L000.target floorAt :=
  taylorMarginAt BoxTrial.P15624L000b.valid BoxTrial.P15624L000c.valid (s := BoxTrial.TL15624L000.sc) (by decide +kernel)
end BoxTrial.TLAt15624L000
