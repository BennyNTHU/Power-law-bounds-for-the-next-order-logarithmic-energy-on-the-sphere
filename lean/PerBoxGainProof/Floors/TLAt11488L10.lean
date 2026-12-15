import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11488L10
namespace BoxTrial.TLAt11488L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11488L10` (staged quad 1478272666e-15) -/
def floorAt : ℚ := 7/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL11488L10.target floorAt :=
  taylorMarginAt BoxTrial.P11488L10b.valid BoxTrial.P11488L10c.valid (s := BoxTrial.TL11488L10.sc) (by decide +kernel)
end BoxTrial.TLAt11488L10
