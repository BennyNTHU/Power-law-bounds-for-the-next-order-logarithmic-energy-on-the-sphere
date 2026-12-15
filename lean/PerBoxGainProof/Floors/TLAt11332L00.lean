import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11332L00
namespace BoxTrial.TLAt11332L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11332L00` (staged quad 34158377735e-15) -/
def floorAt : ℚ := 17/500000
theorem marginAt : BoxMarginAt BoxTrial.TL11332L00.target floorAt :=
  taylorMarginAt BoxTrial.P11332L00b.valid BoxTrial.P11332L00c.valid (s := BoxTrial.TL11332L00.sc) (by decide +kernel)
end BoxTrial.TLAt11332L00
