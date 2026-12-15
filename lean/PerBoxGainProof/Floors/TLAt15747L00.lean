import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15747L00
namespace BoxTrial.TLAt15747L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15747L00` (staged quad 1412349531e-15) -/
def floorAt : ℚ := 7/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL15747L00.target floorAt :=
  taylorMarginAt BoxTrial.P15747L00b.valid BoxTrial.P15747L00c.valid (s := BoxTrial.TL15747L00.sc) (by decide +kernel)
end BoxTrial.TLAt15747L00
