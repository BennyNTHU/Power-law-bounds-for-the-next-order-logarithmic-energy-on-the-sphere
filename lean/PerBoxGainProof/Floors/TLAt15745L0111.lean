import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15745L0111
namespace BoxTrial.TLAt15745L0111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15745L0111` (staged quad 615951455e-15) -/
def floorAt : ℚ := 61/100000000
theorem marginAt : BoxMarginAt BoxTrial.TL15745L0111.target floorAt :=
  taylorMarginAt BoxTrial.P15745L0111b.valid BoxTrial.P15745L0111c.valid (s := BoxTrial.TL15745L0111.sc) (by decide +kernel)
end BoxTrial.TLAt15745L0111
