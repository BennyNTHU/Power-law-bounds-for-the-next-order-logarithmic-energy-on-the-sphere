import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15644L111
namespace BoxTrial.TLAt15644L111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15644L111` (staged quad 289621492e-15) -/
def floorAt : ℚ := 7/25000000
theorem marginAt : BoxMarginAt BoxTrial.TL15644L111.target floorAt :=
  taylorMarginAt BoxTrial.P15644L111b.valid BoxTrial.P15644L111c.valid (s := BoxTrial.TL15644L111.sc) (by decide +kernel)
end BoxTrial.TLAt15644L111
