import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15619L111
namespace BoxTrial.TLAt15619L111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15619L111` (staged quad 109997128e-15) -/
def floorAt : ℚ := 1/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL15619L111.target floorAt :=
  taylorMarginAt BoxTrial.P15619L111b.valid BoxTrial.P15619L111c.valid (s := BoxTrial.TL15619L111.sc) (by decide +kernel)
end BoxTrial.TLAt15619L111
