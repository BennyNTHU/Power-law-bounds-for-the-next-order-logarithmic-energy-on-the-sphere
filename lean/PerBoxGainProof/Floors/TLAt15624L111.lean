import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15624L111
namespace BoxTrial.TLAt15624L111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15624L111` (staged quad 2165918255e-15) -/
def floorAt : ℚ := 21/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL15624L111.target floorAt :=
  taylorMarginAt BoxTrial.P15624L111b.valid BoxTrial.P15624L111c.valid (s := BoxTrial.TL15624L111.sc) (by decide +kernel)
end BoxTrial.TLAt15624L111
