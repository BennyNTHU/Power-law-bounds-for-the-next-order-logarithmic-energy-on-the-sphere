import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL10909L1
namespace BoxTrial.TLAt10909L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL10909L1` (staged quad 78010585552e-15) -/
def floorAt : ℚ := 39/500000
theorem marginAt : BoxMarginAt BoxTrial.TL10909L1.target floorAt :=
  taylorMarginAt BoxTrial.P10909L1b.valid BoxTrial.P10909L1c.valid (s := BoxTrial.TL10909L1.sc) (by decide +kernel)
end BoxTrial.TLAt10909L1
