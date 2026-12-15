import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15903L011
namespace BoxTrial.TLAt15903L011
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15903L011` (staged quad 37451199e-15) -/
def floorAt : ℚ := 37/1000000000
theorem marginAt : BoxMarginAt BoxTrial.TL15903L011.target floorAt :=
  taylorMarginAt BoxTrial.P15903L011b.valid BoxTrial.P15903L011c.valid (s := BoxTrial.TL15903L011.sc) (by decide +kernel)
end BoxTrial.TLAt15903L011
