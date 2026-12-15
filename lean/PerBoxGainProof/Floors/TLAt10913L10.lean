import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL10913L10
namespace BoxTrial.TLAt10913L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL10913L10` (staged quad 74968923149e-15) -/
def floorAt : ℚ := 37/500000
theorem marginAt : BoxMarginAt BoxTrial.TL10913L10.target floorAt :=
  taylorMarginAt BoxTrial.P10913L10b.valid BoxTrial.P10913L10c.valid (s := BoxTrial.TL10913L10.sc) (by decide +kernel)
end BoxTrial.TLAt10913L10
