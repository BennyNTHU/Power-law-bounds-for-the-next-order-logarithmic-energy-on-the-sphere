import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15754L011
namespace BoxTrial.TLAt15754L011
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15754L011` (staged quad 2454477930e-15) -/
def floorAt : ℚ := 3/1250000
theorem marginAt : BoxMarginAt BoxTrial.TL15754L011.target floorAt :=
  taylorMarginAt BoxTrial.P15754L011b.valid BoxTrial.P15754L011c.valid (s := BoxTrial.TL15754L011.sc) (by decide +kernel)
end BoxTrial.TLAt15754L011
