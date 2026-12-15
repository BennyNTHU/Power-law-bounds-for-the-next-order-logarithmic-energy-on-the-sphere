import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15753L011
namespace BoxTrial.TLAt15753L011
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15753L011` (staged quad 2508631018e-15) -/
def floorAt : ℚ := 1/400000
theorem marginAt : BoxMarginAt BoxTrial.TL15753L011.target floorAt :=
  taylorMarginAt BoxTrial.P15753L011b.valid BoxTrial.P15753L011c.valid (s := BoxTrial.TL15753L011.sc) (by decide +kernel)
end BoxTrial.TLAt15753L011
