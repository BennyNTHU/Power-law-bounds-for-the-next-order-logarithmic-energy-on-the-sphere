import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15652L111
namespace BoxTrial.TLAt15652L111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15652L111` (staged quad 78161002e-15) -/
def floorAt : ℚ := 39/500000000
theorem marginAt : BoxMarginAt BoxTrial.TL15652L111.target floorAt :=
  taylorMarginAt BoxTrial.P15652L111b.valid BoxTrial.P15652L111c.valid (s := BoxTrial.TL15652L111.sc) (by decide +kernel)
end BoxTrial.TLAt15652L111
