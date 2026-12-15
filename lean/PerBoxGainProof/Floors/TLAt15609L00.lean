import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15609L00
namespace BoxTrial.TLAt15609L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15609L00` (staged quad 1854663659e-15) -/
def floorAt : ℚ := 9/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL15609L00.target floorAt :=
  taylorMarginAt BoxTrial.P15609L00b.valid BoxTrial.P15609L00c.valid (s := BoxTrial.TL15609L00.sc) (by decide +kernel)
end BoxTrial.TLAt15609L00
