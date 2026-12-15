import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11333L111
namespace BoxTrial.TLAt11333L111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11333L111` (staged quad 24537207256e-15) -/
def floorAt : ℚ := 3/125000
theorem marginAt : BoxMarginAt BoxTrial.TL11333L111.target floorAt :=
  taylorMarginAt BoxTrial.P11333L111b.valid BoxTrial.P11333L111c.valid (s := BoxTrial.TL11333L111.sc) (by decide +kernel)
end BoxTrial.TLAt11333L111
