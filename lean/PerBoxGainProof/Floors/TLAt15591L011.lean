import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15591L011
namespace BoxTrial.TLAt15591L011
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15591L011` (staged quad 6613197778e-15) -/
def floorAt : ℚ := 33/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL15591L011.target floorAt :=
  taylorMarginAt BoxTrial.P15591L011b.valid BoxTrial.P15591L011c.valid (s := BoxTrial.TL15591L011.sc) (by decide +kernel)
end BoxTrial.TLAt15591L011
