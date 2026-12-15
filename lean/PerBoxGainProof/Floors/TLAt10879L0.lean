import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL10879L0
namespace BoxTrial.TLAt10879L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL10879L0` (staged quad 110572628282e-15) -/
def floorAt : ℚ := 11/100000
theorem marginAt : BoxMarginAt BoxTrial.TL10879L0.target floorAt :=
  taylorMarginAt BoxTrial.P10879L0b.valid BoxTrial.P10879L0c.valid (s := BoxTrial.TL10879L0.sc) (by decide +kernel)
end BoxTrial.TLAt10879L0
