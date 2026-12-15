import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15741L00
namespace BoxTrial.TLAt15741L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15741L00` (staged quad 1431468317e-15) -/
def floorAt : ℚ := 7/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL15741L00.target floorAt :=
  taylorMarginAt BoxTrial.P15741L00b.valid BoxTrial.P15741L00c.valid (s := BoxTrial.TL15741L00.sc) (by decide +kernel)
end BoxTrial.TLAt15741L00
