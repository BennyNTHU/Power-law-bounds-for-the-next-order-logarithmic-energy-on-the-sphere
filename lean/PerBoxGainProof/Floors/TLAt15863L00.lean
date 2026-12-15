import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15863L00
namespace BoxTrial.TLAt15863L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15863L00` (staged quad 10351085e-15) -/
def floorAt : ℚ := 1/100000000
theorem marginAt : BoxMarginAt BoxTrial.TL15863L00.target floorAt :=
  taylorMarginAt BoxTrial.P15863L00b.valid BoxTrial.P15863L00c.valid (s := BoxTrial.TL15863L00.sc) (by decide +kernel)
end BoxTrial.TLAt15863L00
