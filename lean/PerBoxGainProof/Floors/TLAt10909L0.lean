import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL10909L0
namespace BoxTrial.TLAt10909L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL10909L0` (staged quad 99961246266e-15) -/
def floorAt : ℚ := 99/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL10909L0.target floorAt :=
  taylorMarginAt BoxTrial.P10909L0b.valid BoxTrial.P10909L0c.valid (s := BoxTrial.TL10909L0.sc) (by decide +kernel)
end BoxTrial.TLAt10909L0
