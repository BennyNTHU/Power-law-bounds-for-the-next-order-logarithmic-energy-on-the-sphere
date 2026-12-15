import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15753L000
namespace BoxTrial.TLAt15753L000
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15753L000` (staged quad 2620989044e-15) -/
def floorAt : ℚ := 13/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL15753L000.target floorAt :=
  taylorMarginAt BoxTrial.P15753L000b.valid BoxTrial.P15753L000c.valid (s := BoxTrial.TL15753L000.sc) (by decide +kernel)
end BoxTrial.TLAt15753L000
