import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15754L000
namespace BoxTrial.TLAt15754L000
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15754L000` (staged quad 2307411713e-15) -/
def floorAt : ℚ := 23/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL15754L000.target floorAt :=
  taylorMarginAt BoxTrial.P15754L000b.valid BoxTrial.P15754L000c.valid (s := BoxTrial.TL15754L000.sc) (by decide +kernel)
end BoxTrial.TLAt15754L000
